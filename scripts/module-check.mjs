#!/usr/bin/env node
// module-check — this module's own checks, beside the template's.
//
// WHY A SEPARATE FILE: scripts/convention-check.mjs is synced from
// mii-kds-module-template (scripts/sync-scripts.sh) and must not be edited
// here. The checks the template does not have live in this file, under the
// numbers they had in convention-check.mjs:
//
//   M12  package.json has the version and the dependencies of sushi-config.yaml
//   M13  no TODO:REVIEW marker or DERIVED review box reaches a release
//   M14  input/data/translations_<lang>.json matches the .po sources
//
// Usage:
//   node scripts/module-check.mjs [--release] [--root <dir>]
//     --release   M13 fails instead of reporting (set by convention-check.yml
//                 on release/** branches)
//     --root      repository root to read (default: current directory)
//
// Exit code: 0 if nothing fails, 1 otherwise. No runtime dependencies.
import { appendFileSync, existsSync, readFileSync, readdirSync } from "node:fs";
import { join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

import { readDependencies, readTopLevel } from "./convention-check.mjs";
import { buildTranslationData, dataPath, serialize } from "./po-to-data.mjs";

const readIfExists = (path) => (existsSync(path) ? readFileSync(path, "utf8") : null);

/** The translation languages (`i18n-lang:`) from sushi-config.yaml; [] when absent. */
export function readTranslationLangs(yaml) {
  const m = yaml.match(/^\s+i18n-lang:\s*\n((?:\s+-\s*[A-Za-z-]+\s*(?:#.*)?\n)+)/m);
  return m ? [...m[1].matchAll(/-\s*([A-Za-z-]+)/g)].map((x) => x[1]) : [];
}

/** M12: differences between package.json and sushi-config.yaml. */
export function packageJsonDiffs(sushiConfig, packageJson) {
  if (packageJson === null) return ["package.json is missing"];
  const diffs = [];
  const version = readTopLevel(sushiConfig, "version");
  if (packageJson.version !== version) diffs.push(`version ${packageJson.version} != ${version}`);
  const actual = packageJson.dependencies || {};
  const wanted = Object.fromEntries(readDependencies(sushiConfig).map((d) => [d.name, d.version]));
  for (const [name, v] of Object.entries(wanted)) {
    if (!(name in actual)) diffs.push(`${name} missing in package.json`);
    else if (actual[name] !== v) diffs.push(`${name} ${actual[name]} != ${v}`);
  }
  for (const name of Object.keys(actual)) if (!(name in wanted)) diffs.push(`${name} only in package.json`);
  return diffs;
}

/** M13: lines with a review marker; both markers would render in the published guide. */
export function scanReviewMarkers(root) {
  const langs = readTranslationLangs(readIfExists(join(root, "sushi-config.yaml")) || "");
  const dirs = ["input", ...langs.map((lang) => `input/translations/${lang}`)]
    .flatMap((base) => [`${base}/pagecontent`, `${base}/intro-notes`]);
  const hits = [];
  for (const dir of dirs) {
    if (!existsSync(join(root, dir))) continue;
    for (const f of readdirSync(join(root, dir)).filter((name) => name.endsWith(".md"))) {
      readFileSync(join(root, dir, f), "utf8").split("\n").forEach((line, i) => {
        if (/TODO:REVIEW|<!--\s*DERIVED:/.test(line)) hits.push(`${dir}/${f}:${i + 1}`);
      });
    }
  }
  return hits;
}

/** M14: languages whose derived data file is missing or stale. */
export function staleTranslationData(root) {
  return Object.entries(buildTranslationData(root))
    .filter(([lang, perResource]) => readIfExists(dataPath(root, lang)) !== serialize(perResource))
    .map(([lang]) => lang);
}

export function runChecks(root, release) {
  const sushiConfig = readFileSync(join(root, "sushi-config.yaml"), "utf8");
  const manifest = readIfExists(join(root, "package.json"));
  const diffs = packageJsonDiffs(sushiConfig, manifest && JSON.parse(manifest));
  const markers = scanReviewMarkers(root);
  const stale = staleTranslationData(root);
  return [
    { id: "M12 package.json parity", ok: !diffs.length,
      observed: diffs.join("; ") || "version + dependencies match sushi-config.yaml" },
    { id: "M13 review markers", ok: !markers.length || !release,
      observed: markers.length
        ? `${markers.length} marker line(s), first: ${markers.slice(0, 3).join(", ")}${release ? "; resolve them before a release" : " (allowed until the release)"}`
        : "none present" },
    { id: "M14 translation data", ok: !stale.length,
      observed: stale.length
        ? `stale or missing for: ${stale.join(", ")}; run node scripts/po-to-data.mjs and commit input/data/`
        : "in step with input/translations/" },
  ];
}

function main(argv) {
  const at = argv.indexOf("--root");
  const root = at >= 0 ? argv[at + 1] : ".";
  const release = argv.includes("--release");
  const findings = runChecks(root, release);
  const report = [
    `# Module check (${release ? "release" : "development"})`, "",
    "| Assertion | Status | Observed |", "| --- | --- | --- |",
    ...findings.map((f) => `| ${f.id} | ${f.ok ? "PASS" : "FAIL"} | ${f.observed.replaceAll("|", "\\|")} |`),
  ].join("\n");
  console.log(report);
  if (process.env.GITHUB_STEP_SUMMARY) appendFileSync(process.env.GITHUB_STEP_SUMMARY, `${report}\n`);
  const failed = findings.filter((f) => !f.ok);
  for (const f of failed) console.error(`::error::${f.id}: ${f.observed}`);
  return failed.length ? 1 : 0;
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  process.exitCode = main(process.argv.slice(2));
}
