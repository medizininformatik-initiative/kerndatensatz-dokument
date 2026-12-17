#!/usr/bin/env node
// convention-check — the mechanical, placeholder-aware implementation of the
// HARD module-metadata contract (Section 1 of
// skills/wiki-consistency-check/references/check-matrix.md). This is THE single
// metadata checker for the project — do NOT add a second linter beside it.
//
// It checks the fixed metadata contract only. The advisory repo ↔ MII-wiki
// drift findings (Section 2 of the check matrix) are a manual review; they are
// never failed here.
//
// Usage:
//   node scripts/convention-check.mjs [--release] [--root <dir>]
//     --release   strict mode: an unresolved {{PLACEHOLDER}} is a FAILURE
//                 (a module must not release with placeholders). The CI
//                 workflow sets this automatically on release/** branches.
//     --root      repository root to read (default: current directory).
//
// Exit code: 0 if no hard violation, 1 otherwise. Zero runtime dependencies
// (Node >= 18). The pure logic lives in `evaluate()` so it can be unit-tested
// (see convention-check.test.mjs) without touching the file system.

import { readFileSync, existsSync, appendFileSync, readdirSync } from "node:fs";
import { join } from "node:path";
import { buildTranslationData, dataPath, serialize } from "./po-to-data.mjs";

// The machine-readable marker an OPTIONAL (0..1) page carries until the module
// decides to keep or remove it — see docs/optional-pages.md. Deleting the
// banner + marker comment from a page removes every occurrence of this string.
export const OPTIONAL_MARKER = "OPTIONAL-PAGE";
// Marks a scaffold-only illustrative example inside a page (e.g. the Person
// example in security-and-privacy.md's module-specific section). Like the
// optional-page banners it is a "decide me": fine in development, must be
// removed (both languages) before a release — rule M11.
export const ILLUSTRATIVE_MARKER = "ILLUSTRATIVE-EXAMPLE";

// ── value extraction (no YAML dependency; line-oriented, comment/quote aware) ──

/** Read a top-level `key: value` from a YAML string. Returns the trimmed value
 * with surrounding quotes and a trailing ` # comment` removed, or null. */
export function readTopLevel(yaml, key) {
  const re = new RegExp(`^${key.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}:[ \\t]*(.*)$`, "m");
  const m = yaml.match(re);
  if (!m) return null;
  let v = m[1].trim();
  // A quoted value ends at its MATCHING quote, and whatever follows - a
  // trailing comment included - is not part of it. The earlier order
  // (quote-strip only when the whole string ends in a quote, comment-strip
  // after) made `title: "MII X" # comment` keep its quotes and fail M4
  // spuriously, while a ` #` INSIDE the quotes must survive.
  const q = v[0];
  if (q === '"' || q === "'") {
    const end = v.indexOf(q, 1);
    if (end > 0) return v.slice(1, end);
  }
  const c = v.search(/\s+#/);
  if (c >= 0) v = v.slice(0, c).trim();
  return v;
}

/** Read the `dependencies:` block as an array of { name, version }. */
export function readDependencies(yaml) {
  const lines = yaml.split(/\r?\n/);
  const out = [];
  let inBlock = false;
  for (const line of lines) {
    if (/^dependencies:\s*(#.*)?$/.test(line)) { inBlock = true; continue; }
    if (!inBlock) continue;
    if (/^\S/.test(line)) break; // dedent → block ended
    const m = line.match(/^\s+([A-Za-z0-9._-]+):\s*(.*?)\s*(#.*)?$/);
    if (!m) continue;
    let ver = m[2].trim().replace(/^["']|["']$/g, "");
    out.push({ name: m[1], version: ver });
  }
  return out;
}


/** Read the `i18n-lang:` list (the TRANSLATION languages) from sushi-config.yaml; [] when absent. */
export function readTranslationLangs(yaml) {
  if (!yaml) return [];
  const m = yaml.match(/^\s+i18n-lang:\s*\n((?:\s+-\s*[A-Za-z-]+\s*(?:#.*)?\n)+)/m);
  if (!m) return [];
  return [...m[1].matchAll(/-\s*([A-Za-z-]+)/g)].map((x) => x[1]);
}

/** Read `template = ...` from ig.ini. */
export function readIgIniTemplate(igIni) {
  if (!igIni) return null;
  const m = igIni.match(/^template\s*=\s*(.+?)\s*$/m);
  return m ? m[1].trim() : null;
}

const PLACEHOLDER = /\{\{[^}]+\}\}/;
// The floating labels. Keep this set identical to the publication gate's ERE in
// .github/workflows/go-publish.yml ("Formal publication requires a pinned IG
// template") — the two are deliberate defence in depth, so they must move
// together.
const FLOATING = /(^|#)(current|latest|dev|cibuild)$/i;

function isPlaceholder(value) {
  return PLACEHOLDER.test(value);
}

/** Check a value shaped `<prefix><variable>`. charClass is the RegExp source of
 * the character class allowed in the variable part. */
function checkPrefixed(value, prefix, charClass) {
  if (!value.startsWith(prefix)) return { ok: false, reason: `must start with "${prefix}"` };
  const rest = value.slice(prefix.length);
  if (isPlaceholder(rest)) {
    const ok = new RegExp(`^${charClass}*\\{\\{[^}]+\\}\\}${charClass}*$`).test(rest);
    return { ok, parameterized: true, reason: ok ? null : `parameterized part "${rest}" is malformed` };
  }
  const ok = new RegExp(`^${charClass}+$`).test(rest);
  return { ok, parameterized: false, reason: ok ? null : `"${rest}" does not match ${charClass}+` };
}

// ── the pure evaluation ───────────────────────────────────────────────────────

/**
 * @param {object} inputs
 * @param {string|null} inputs.sushiConfig  raw sushi-config.yaml (or null)
 * @param {string|null} inputs.igIni        raw ig.ini (or null)
 * @param {object|null} inputs.packageJson  parsed package/package.json (or null)
 * @param {boolean}     inputs.release      strict mode (placeholders fail)
 * @param {boolean}     inputs.demoPagePresent  whether the scaffold's
 *        demonstration page is still in the tree (release-mode failure)
 * @param {Array<{page: string, en: string, de: string}>|null} inputs.optionalPages
 *        one entry per page name that carries the OPTIONAL-PAGE marker in at
 *        least one language; `en`/`de` are "marked" | "unmarked" | "absent"
 *        (null = the scan did not run, e.g. in unit tests without a tree)
 * @returns {{ findings: Array, ok: boolean }}
 */
export function evaluate({ sushiConfig = null, igIni = null, packageJson = null, modulePackageJson = null, release = false, demoPagePresent = false, optionalPages = null, duplicateHeadings = null, illustrativeExamples = null, reviewMarkers = null, translationData = null } = {}) {
  const findings = [];
  const add = (id, applies, status, observed, message) =>
    findings.push({ id, applies, status, observed, message });

  // A field is a hard failure when it is malformed, when it is missing, or —
  // in release mode — when it is still parameterized.
  const field = (id, value, checkFn) => {
    if (value === null || value === undefined) {
      add(id, "module", "fail", null, "field not found in sushi-config.yaml");
      return;
    }
    const r = checkFn(value);
    if (!r.ok) {
      add(id, "module", "fail", value, r.reason);
    } else if (r.parameterized) {
      if (release) add(id, "module", "fail", value, "unresolved placeholder on a release branch");
      else add(id, "module", "parameterized", value, "parameterized (template) — pattern OK");
    } else {
      add(id, "module", "pass", value, "OK");
    }
  };

  // ── Section 1a — module metadata contract ──
  if (sushiConfig !== null) {
    field("M1 packageId", readTopLevel(sushiConfig, "packageId"), (v) =>
      checkPrefixed(v, "de.medizininformatikinitiative.kerndatensatz.", "[a-z0-9-]"));

    field("M2 id", readTopLevel(sushiConfig, "id"), (v) => {
      const r = checkPrefixed(v, "mii-ig-", "[a-z0-9-]");
      if (r.ok && v.length > 64) return { ok: false, reason: "id exceeds 64 characters" };
      return r;
    });

    field("M3 name", readTopLevel(sushiConfig, "name"), (v) =>
      checkPrefixed(v, "MII_IG_", "[A-Za-z0-9_]"));

    field("M4 title", readTopLevel(sushiConfig, "title"), (v) => {
      if (!/^MII .+/.test(v)) return { ok: false, reason: 'title must start with "MII " and name the module' };
      return { ok: true, parameterized: isPlaceholder(v) };
    });

    // M5 — the MII canonical universe has THREE spaces, not one (measured
    // across the medizininformatik-initiative kerndatensatz repositories,
    // 2026-08-27): `/fhir/ext/<module>` ×14 (Erweiterungsmodule — patho,
    // onko, biobank, …), `/fhir/core/<module>` ×7 (labor, diagnose, fall,
    // medikation, …) and bare `/fhir/<module>` ×5 (base, meta, mikrobio,
    // studie, symptom). A canonical is IMMUTABLE — every profile URL hangs
    // off it — so this check accepts every space published modules already
    // use rather than demanding a breaking rename (raised by the Pathologie
    // module team). Which space a NEW module should choose is TF-KDS
    // governance, not this check's business.
    field("M5 canonical", readTopLevel(sushiConfig, "canonical"), (v) => {
      const prefix = "https://www.medizininformatik-initiative.de/fhir/";
      let value = v;
      for (const space of ["ext/", "core/"]) {
        if (v.startsWith(prefix + space)) {
          value = prefix + v.slice(prefix.length + space.length);
          break;
        }
      }
      const result = checkPrefixed(value, prefix, "[a-z0-9-]");
      if (!result.ok && result.reason && !result.reason.startsWith("must start")) {
        result.reason +=
          " (allowed canonical spaces: …/fhir/<module>, …/fhir/ext/<module>, …/fhir/core/<module>)";
      }
      return result;
    });

    field("M6 version", readTopLevel(sushiConfig, "version"), (v) => {
      if (isPlaceholder(v)) return { ok: true, parameterized: true };
      return { ok: /^\d{4}\.\d+\.\d+(-[0-9A-Za-z.-]+)?$/.test(v), parameterized: false, reason: "version must be CalVer YYYY.n.n with an optional prerelease suffix, e.g. 2027.0.0-draft.1 (modules never use SemVer)" };
    });

    // M7 — no floating label anywhere (always hard, both branches).
    const floats = [];
    for (const d of readDependencies(sushiConfig)) {
      if (FLOATING.test(d.version)) floats.push(`dependency ${d.name}: ${d.version}`);
    }
    const tmpl = readIgIniTemplate(igIni);
    if (tmpl && FLOATING.test(tmpl)) floats.push(`ig.ini template = ${tmpl}`);
    if (floats.length > 0) {
      add("M7 no floating pins", "module", "fail", floats.join("; "),
        "no dependency or template may pin to current/latest/dev/cibuild");
    } else {
      add("M7 no floating pins", "module", "pass", tmpl ? `template = ${tmpl}` : "n/a", "OK");
    }

    // In release mode the ig.ini template must be a real pinned reference, not
    // the bring-up TODO placeholder (mirrors go-publish.yml).
    if (release && tmpl && /todo/i.test(tmpl)) {
      add("M7 template pinned", "module", "fail", `template = ${tmpl}`,
        "a release must reference a pinned IG template, not the TODO placeholder");
    }
  } else {
    add("Section 1a", "module", "skip", null, "no sushi-config.yaml found");
  }


  // M8 — the scaffold's demonstration page must not reach a release. It is
  // shipped so an author can see the artifact-rendering mechanisms working,
  // and it renders THIS scaffold's starter artefacts, so publishing it in a
  // real module ships someone else's example profile as if it were content.
  // Development builds keep it: deleting it at creation would mean nobody
  // ever reads it. Release is the moment it must be gone.
  if (demoPagePresent) {
    add(
      "M8", "module", release ? "fail" : "pass",
      "input/pagecontent/rendering-artifacts.md present",
      release
        ? "the demonstration page is still present on a release branch — remove all of: " +
          "input/pagecontent/rendering-artifacts.md, " +
          "input/translations/<lang>/pagecontent/rendering-artifacts.md, " +
          "the rendering-artifacts.md entry in sushi-config.yaml pages:, " +
          "the menu entry in input/includes/menu.xml and " +
          "input/translations/<lang>/includes/menu.xml, " +
          "the demo/ directory (its Liquid template), and the generator " +
          "scripts/gen-rendering-demo.py with its demo-en.md, demo-de.md and " +
          "rendering-demo-codes.json inputs"
        : "demonstration page present — fine in development; it must be removed before a release",
    );
  }

  // M9 — OPTIONAL (0..1) menu entries must be DECIDED before a release. The
  // approved MII module menu marks some pages optional (docs/optional-pages.md);
  // each ships with an OPTIONAL-PAGE marker + a visible banner. Keeping the
  // page = deleting the marker in BOTH languages; dropping it = removing the
  // page per the documented procedure. Development builds tolerate undecided
  // markers (that is what makes them visible to reviewers); a release must not
  // ship a page that says "decide me" to its readers.
  if (optionalPages !== null) {
    // Symmetry first (both modes): a marker present in one language but not
    // the other means the decision was executed halfway — the rendered
    // languages would disagree about whether the page is settled.
    const asymmetric = optionalPages.filter((p) => p.en !== p.de);
    for (const p of asymmetric) {
      add("M9 optional pages", "module", "fail",
        `${p.page}: default=${p.en}, translation=${p.de}`,
        `the OPTIONAL-PAGE marker of ${p.page} differs between the default-language page and its translation — ` +
        "apply the keep/remove decision to BOTH languages (see docs/optional-pages.md)");
    }
    const undecided = optionalPages.filter((p) => p.en === "marked" && p.de === "marked");
    if (undecided.length > 0) {
      add("M9 optional pages", "module", release ? "fail" : "pass",
        undecided.map((p) => p.page).join(", "),
        release
          ? "optional pages still carry their OPTIONAL-PAGE marker on a release branch — decide each one: " +
            "KEEP it (delete the banner + marker comment in input/pagecontent/<page> AND " +
            "input/translations/<lang>/pagecontent/<page>) or REMOVE it (follow the per-entry procedure in " +
            "docs/optional-pages.md: delete both page files, the menu entry in both menu.xml files, " +
            "the sushi-config.yaml pages: entry and the page's unit in the IG-level .po catalogue)"
          : "optional pages awaiting a keep/remove decision — fine in development; decide each before a release (docs/optional-pages.md)");
    } else if (asymmetric.length === 0) {
      add("M9 optional pages", "module", "pass", "none undecided", "OK");
    }

    // M10 — see scanDuplicateHeadings
    {
      const problems = duplicateHeadings || [];
      if (problems.length)
        add("M10 duplicate headings", "module", "fail", problems.join("; "),
          "remove the redundant heading — the publisher already renders the page title as the section heading");
      else add("M10 duplicate headings", "module", "pass", "no page repeats its title or a parent heading", "OK");
    }
  }

  // M11 — scaffold-only ILLUSTRATIVE-EXAMPLE blocks (e.g. the Person example
  // in security-and-privacy.md's module-specific section) must be removed
  // before a release, in BOTH languages. Same semantics as M9: development
  // builds tolerate them (that is what makes them visible to reviewers); a
  // release must not ship an example that says "remove me" to its readers.
  if (illustrativeExamples !== null) {
    const asymmetric = illustrativeExamples.filter((p) => p.en !== p.de);
    for (const p of asymmetric) {
      add("M11 illustrative examples", "module", "fail",
        `${p.page}: default=${p.en}, translation=${p.de}`,
        `the ILLUSTRATIVE-EXAMPLE marker of ${p.page} differs between the default-language page and its translation — ` +
        "remove the example box AND its marker comment from BOTH languages together");
    }
    const undecided = illustrativeExamples.filter((p) => p.en === "marked" && p.de === "marked");
    if (undecided.length > 0) {
      add("M11 illustrative examples", "module", release ? "fail" : "pass",
        undecided.map((p) => p.page).join(", "),
        release
          ? "pages still carry a scaffold ILLUSTRATIVE-EXAMPLE block on a release branch — delete the " +
            "example box and its marker comment in input/pagecontent/<page> AND " +
            "input/translations/<lang>/pagecontent/<page> (write the module's own content or adopt the " +
            "documented default text)"
          : "scaffold illustrative examples still present — fine in development; remove each before a release");
    } else if (asymmetric.length === 0) {
      add("M11 illustrative examples", "module", "pass", "none present", "OK");
    }
  }

  // ── Section 1b — template PACKAGE manifest (only when present) ──

  // M12 — a root package.json (the FHIR package manifest the MII reusable
  // Java validation reads) must not drift from sushi-config.yaml: same
  // version, same dependency map. Measured drift once shipped within days of
  // a migration (base 2026.0.0 vs 2026.0.1, two dependencies missing).
  if (sushiConfig !== null && modulePackageJson !== null) {
    const diffs = [];
    const sv = readTopLevel(sushiConfig, "version");
    if (sv && modulePackageJson.version !== sv) diffs.push(`version ${modulePackageJson.version} != ${sv}`);
    const pd = modulePackageJson.dependencies || {};
    const sd = Object.fromEntries(readDependencies(sushiConfig).map((d) => [d.name, d.version]));
    for (const [n, v] of Object.entries(sd)) {
      if (!(n in pd)) diffs.push(`${n} missing in package.json`);
      else if (pd[n] !== v) diffs.push(`${n} ${pd[n]} != ${v}`);
    }
    for (const n of Object.keys(pd)) if (!(n in sd)) diffs.push(`${n} only in package.json`);
    add("M12 package.json parity", "module", diffs.length ? "fail" : "pass",
      diffs.length ? diffs.join("; ") : "version + dependencies match sushi-config.yaml",
      "package.json (root FHIR manifest) must carry the same version and dependency map as sushi-config.yaml");
  }



  // M14 — translation data parity. Pages that build tables with the publisher's
  // sql directives look translations up in input/data/translations_<lang>.json,
  // which scripts/po-to-data.mjs derives from input/translations/<lang>/*.po.
  // A stale or missing data file silently renders source-language text.
  if (translationData !== null) {
    const stale = translationData.filter((t) => t.actual !== t.expected).map((t) => t.lang);
    if (translationData.length === 0) add("M14 translation data", "module", "pass", "no resource .po files", "nothing to derive");
    else add("M14 translation data", "module", stale.length ? "fail" : "pass",
      stale.length ? `input/data/translations_<lang>.json stale or missing for: ${stale.join(", ")}` : `${translationData.length} language(s) in step with input/translations/`,
      stale.length ? "run `node scripts/po-to-data.mjs` and commit input/data/" : "derived data files match the .po sources");
  }

  // M13 — review markers. TODO:REVIEW comments and DERIVED review boxes are
  // legitimate while a page is being migrated or translated, and they render
  // verbatim; a release must not carry them (Gate B/C sign-off = their removal).
  if (reviewMarkers !== null) {
    if (reviewMarkers.length === 0) add("M13 review markers", "module", "pass", "none present", "no TODO:REVIEW / DERIVED marker in narrative sources");
    else add("M13 review markers", "module", release ? "fail" : "pass",
      `${reviewMarkers.length} marker line(s), first: ${reviewMarkers.slice(0, 3).join(", ")}`,
      release ? "review markers still present on a release branch — resolve every TODO:REVIEW and DERIVED box (Gates B/C) before releasing"
              : "review markers present — fine in development; a release branch must not carry them");
  }

  if (packageJson !== null) {
    const t1 = packageJson.name === "de.medizininformatikinitiative.template";
    add("T1 package name", "template", t1 ? "pass" : "fail", packageJson.name || null,
      t1 ? "OK" : "expected de.medizininformatikinitiative.template");
    const t2 = packageJson.type === "fhir.template";
    add("T2 package type", "template", t2 ? "pass" : "fail", packageJson.type || null,
      t2 ? "OK" : "expected fhir.template");
    const t3 = typeof packageJson.version === "string" && /^\d+\.\d+\.\d+$/.test(packageJson.version);
    add("T3 SemVer version", "template", t3 ? "pass" : "fail", packageJson.version || null,
      t3 ? "OK" : "template packages use SemVer x.y.z");
    const base = packageJson.dependencies && packageJson.dependencies["fhir2.base.template"];
    const t4 = typeof base === "string" && /^\d+\.\d+\.\d+$/.test(base) && !FLOATING.test(base);
    add("T4 base template pinned", "template", t4 ? "pass" : "fail", base || null,
      t4 ? "OK" : 'fhir2.base.template must be a fixed version (never #current)');
  } else {
    add("Section 1b", "template", "skip", null, "no package/package.json (not a template package repo)");
  }

  const ok = !findings.some((f) => f.status === "fail");
  return { findings, ok };
}

// ── CLI ───────────────────────────────────────────────────────────────────────

function parseArgs(argv) {
  const args = { release: false, root: process.cwd() };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === "--release") args.release = true;
    else if (argv[i] === "--root") args.root = argv[++i];
    else { console.error(`Unknown argument: ${argv[i]}`); process.exit(2); }
  }
  return args;
}

function readIfExists(path) {
  return existsSync(path) ? readFileSync(path, "utf8") : null;
}

/** Scan the two pagecontent trees for OPTIONAL-PAGE markers and pair the
 * languages per page name. Exported for the unit test. */
export function scanOptionalPages(root) {
  // Keys keep their historical names (en = default-language tree, de = the
  // translation tree) so the asymmetry logic in evaluate() is unchanged; the
  // translation DIRECTORY comes from sushi-config `i18n-lang:` (a German-first
  // module translates into en, the template default into de).
  const tlang = readTranslationLangs(readIfExists(join(root, "sushi-config.yaml")) || "")[0] || "de";
  const dirs = {
    en: join(root, "input", "pagecontent"),
    de: join(root, "input", "translations", tlang, "pagecontent"),
  };
  const state = {}; // page name → { en, de }
  for (const [lang, dir] of Object.entries(dirs)) {
    if (!existsSync(dir)) continue;
    for (const name of readdirSync(dir)) {
      if (!name.endsWith(".md")) continue;
      const marked = readFileSync(join(dir, name), "utf8").includes(OPTIONAL_MARKER);
      state[name] = state[name] || {};
      state[name][lang] = marked ? "marked" : "unmarked";
    }
  }
  // Only pages that carry a marker in at least one language concern M9; a page
  // missing on one side counts as "absent" there.
  return Object.entries(state)
    .filter(([, s]) => s.en === "marked" || s.de === "marked")
    .map(([page, s]) => ({ page, en: s.en || "absent", de: s.de || "absent" }))
    .sort((a, b) => a.page.localeCompare(b.page));
}

// Same shape as scanOptionalPages, for the ILLUSTRATIVE-EXAMPLE marker (M11).
export function scanIllustrativeExamples(root) {
  // Keys keep their historical names (en = default-language tree, de = the
  // translation tree) so the asymmetry logic in evaluate() is unchanged; the
  // translation DIRECTORY comes from sushi-config `i18n-lang:` (a German-first
  // module translates into en, the template default into de).
  const tlang = readTranslationLangs(readIfExists(join(root, "sushi-config.yaml")) || "")[0] || "de";
  const dirs = {
    en: join(root, "input", "pagecontent"),
    de: join(root, "input", "translations", tlang, "pagecontent"),
  };
  const state = {};
  for (const [lang, dir] of Object.entries(dirs)) {
    if (!existsSync(dir)) continue;
    for (const name of readdirSync(dir)) {
      if (!name.endsWith(".md")) continue;
      const marked = readFileSync(join(dir, name), "utf8").includes(ILLUSTRATIVE_MARKER);
      state[name] = state[name] || {};
      state[name][lang] = marked ? "marked" : "unmarked";
    }
  }
  return Object.entries(state)
    .filter(([, s]) => s.en === "marked" || s.de === "marked")
    .map(([page, s]) => ({ page, en: s.en || "absent", de: s.de || "absent" }))
    .sort((a, b) => a.page.localeCompare(b.page));
}


// M10 — duplicated section headings. The publisher renders each page's title as
// its section heading, so a first in-page heading REPEATING the title numbers as
// "N." and "N.1" with identical text; likewise a heading repeating its parent.
// Both shapes shipped once (security-and-privacy et al., fixed 2026-08-14).

/**
 * Review markers that must not reach a published guide: `TODO:REVIEW` comments
 * and `DERIVED:` review boxes in narrative sources. Both ship verbatim into the
 * rendered HTML (the publisher strips nothing), so on a release branch they
 * are a hard failure; in development they are the normal state of a migrated
 * or half-reviewed page.
 */
export function scanReviewMarkers(root) {
  const hits = [];
  const roots = ["input/pagecontent", "input/intro-notes"];
  for (const lang of readTranslationLangs(readIfExists(join(root, "sushi-config.yaml")) || ""))
    roots.push(`input/translations/${lang}/pagecontent`, `input/translations/${lang}/intro-notes`);
  for (const dir of roots) {
    let files = [];
    try { files = readdirSync(join(root, dir)).filter((f) => f.endsWith(".md")); } catch { continue; }
    for (const f of files) {
      const lines = readFileSync(join(root, dir, f), "utf8").split("\n");
      lines.forEach((l, i) => { if (/TODO:REVIEW|<!--\s*DERIVED:/.test(l)) hits.push(`${dir}/${f}:${i + 1}`); });
    }
  }
  return hits;
}

function scanDuplicateHeadings(root) {
  const norm = (s) => s.replace(/^[0-9.]+\s*/, "").trim().toLowerCase();
  // page titles: the default language from sushi-config pages:, each
  // translation from its IG-level .po (msgid = the default-language title)
  const titlesDefault = {};
  const sushi = readIfExists(join(root, "sushi-config.yaml")) || "";
  let inPages = false, cur = null;
  for (const line of sushi.split("\n")) {
    if (/^pages:\s*$/.test(line)) { inPages = true; continue; }
    if (inPages && /^[a-zA-Z_-]+:/.test(line)) break;
    let m = /^\s+([A-Za-z0-9._{}-]+)\.md:\s*$/.exec(line);
    if (inPages && m) cur = m[1];
    m = /^\s+title:\s*(.+)$/.exec(line);
    if (inPages && m && cur) titlesDefault[cur] = m[1].trim().replace(/^["']|["']$/g, "");
  }
  // Translation languages come from sushi-config `i18n-lang:` (German-first modules
  // translate INTO en; template-default modules into de) — never hardcoded.
  const dirs = [["input/pagecontent", titlesDefault], ["input/intro-notes", null]];
  for (const lang of readTranslationLangs(sushi)) {
    const titlesLang = {};
    try {
      const po = readdirSync(join(root, "input", "translations", lang))
        .find((f) => /^ImplementationGuide-.*\.po$/.test(f));
      if (po) {
        const raw = readFileSync(join(root, "input", "translations", lang, po), "utf8");
        for (const m of raw.matchAll(/msgid "([^"]+)"\nmsgstr "([^"]+)"/g)) {
          for (const [page, title] of Object.entries(titlesDefault)) if (title === m[1]) titlesLang[page] = m[2];
        }
      }
    } catch { /* no catalogue for this language: pages checked for parent-duplicates only */ }
    dirs.push([`input/translations/${lang}/pagecontent`, titlesLang], [`input/translations/${lang}/intro-notes`, null]);
  }
  const problems = [];
  for (const [dir, titles] of dirs) {
    let files = [];
    try { files = readdirSync(join(root, dir)).filter((f) => f.endsWith(".md")); } catch { continue; }
    for (const f of files) {
      const lines = readFileSync(join(root, dir, f), "utf8").split("\n");
      const heads = [];
      for (let i = 0; i < lines.length; i++) {
        const m = /^(#{1,6})\s+(.*)$/.exec(lines[i]);
        if (m) heads.push([i + 1, m[1].length, m[2].trim()]);
      }
      if (!heads.length) continue;
      const title = titles ? titles[f.replace(/\.md$/, "")] : undefined;
      if (title && norm(heads[0][2]) === norm(title))
        problems.push(`${dir}/${f}:${heads[0][0]} first heading repeats the page title ("${heads[0][2]}")`);
      const stack = [];
      for (const [ln, lvl, txt] of heads) {
        while (stack.length && stack[stack.length - 1][1] >= lvl) stack.pop();
        if (stack.length && norm(stack[stack.length - 1][2]) === norm(txt))
          problems.push(`${dir}/${f}:${ln} heading repeats its parent heading ("${txt}")`);
        stack.push([ln, lvl, txt]);
      }
    }
  }
  return problems;
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const sushiConfig = readIfExists(join(args.root, "sushi-config.yaml"));
  const igIni = readIfExists(join(args.root, "ig.ini"));
  const packageJsonRaw = readIfExists(join(args.root, "package", "package.json"));
  const packageJson = packageJsonRaw ? JSON.parse(packageJsonRaw) : null;
  const modulePackageJsonRaw = readIfExists(join(args.root, "package.json"));
  const modulePackageJson = modulePackageJsonRaw ? JSON.parse(modulePackageJsonRaw) : null;
  const demoPagePresent = existsSync(
    join(args.root, "input", "pagecontent", "rendering-artifacts.md"),
  );
  const optionalPages = scanOptionalPages(args.root);
  const duplicateHeadings = scanDuplicateHeadings(args.root);
  const illustrativeExamples = scanIllustrativeExamples(args.root);
  const reviewMarkers = scanReviewMarkers(args.root);
  const translationData = Object.entries(buildTranslationData(args.root)).map(([lang, perResource]) => ({ lang, expected: serialize(perResource), actual: readIfExists(dataPath(args.root, lang)) }));

  const { findings, ok } = evaluate({
    sushiConfig, igIni, packageJson, modulePackageJson, release: args.release, demoPagePresent, optionalPages, duplicateHeadings, illustrativeExamples, reviewMarkers, translationData,
  });

  const mode = args.release ? "release (strict)" : "development (placeholder-tolerant)";
  const lines = [];
  lines.push(`# Convention check — module-metadata contract (${mode})`);
  lines.push("");
  lines.push("| Assertion | Applies | Status | Observed |");
  lines.push("| --- | --- | --- | --- |");
  const icon = { pass: "PASS", parameterized: "PARAM", fail: "FAIL", skip: "skip" };
  for (const f of findings) {
    const obs = f.observed === null || f.observed === undefined ? "" : String(f.observed).replace(/\|/g, "\\|");
    lines.push(`| ${f.id} | ${f.applies} | ${icon[f.status] || f.status} | ${obs} |`);
  }
  lines.push("");
  lines.push(ok ? "Result: PASS — no hard violation." : "Result: FAIL — hard violation(s) above.");
  lines.push("");
  lines.push("Advisory repo/wiki drift findings (Section 2 of the check matrix) are not evaluated here; they are reviewed by hand.");
  const report = lines.join("\n");

  console.log(report);
  if (process.env.GITHUB_STEP_SUMMARY) {
    try { appendFileSync(process.env.GITHUB_STEP_SUMMARY, report + "\n"); } catch { /* summary is best-effort */ }
  }
  for (const f of findings) {
    if (f.status === "fail") console.error(`::error::${f.id}: ${f.message} (observed: ${f.observed ?? "none"})`);
  }
  process.exit(ok ? 0 : 1);
}

// Run as CLI only when invoked directly (not when imported by the test).
if (import.meta.url === `file://${process.argv[1]}`) {
  main();
}
