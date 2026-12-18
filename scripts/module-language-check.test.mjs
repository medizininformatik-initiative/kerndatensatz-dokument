// Tests for scripts/module-language-check.sh: the structural checks (language
// settings in sushi-config.yaml, no tracked English translation folder, the
// header of every German twin) and one prose pattern. Each case copies a
// minimal fixture into a temporary git repository and runs the guard there.
//
// Run with:  node --test scripts/module-language-check.test.mjs
import { test } from "node:test";
import assert from "node:assert/strict";
import { execFileSync, spawnSync } from "node:child_process";
import { mkdtempSync, mkdirSync, rmSync, writeFileSync, copyFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const guard = fileURLToPath(new URL("./module-language-check.sh", import.meta.url));

const CONFIG = `id: x
parameters:
  i18n-default-lang: en
  i18n-lang:
    - de
  translation-sources:
    - input/translations/de
`;

const PAGE = "<!-- markdownlint-disable MD041 -->\nEnglish page.\n";
const TWIN =
  "<!-- markdownlint-disable MD041 -->\n" +
  "<!-- German translation of the English default page input/pagecontent/a.md.\n" +
  "     Keep structure, headings and links 1:1 with the source; translate only the text. -->\n" +
  "Deutsche Seite.\n";

function fixture(files) {
  const root = mkdtempSync(join(tmpdir(), "lmc-"));
  const all = {
    "sushi-config.yaml": CONFIG,
    "input/pagecontent/a.md": PAGE,
    "input/translations/de/pagecontent/a.md": TWIN,
    ...files,
  };
  for (const [path, content] of Object.entries(all)) {
    if (content === null) continue;
    mkdirSync(dirname(join(root, path)), { recursive: true });
    writeFileSync(join(root, path), content);
  }
  mkdirSync(join(root, "scripts"));
  copyFileSync(guard, join(root, "scripts/module-language-check.sh"));
  execFileSync("git", ["init", "-q"], { cwd: root });
  execFileSync("git", ["add", "-A"], { cwd: root });
  return root;
}

function run(files = {}) {
  const root = fixture(files);
  try {
    const r = spawnSync("bash", ["scripts/module-language-check.sh"], { cwd: root, encoding: "utf8" });
    return { status: r.status, out: r.stdout + r.stderr };
  } finally {
    rmSync(root, { recursive: true, force: true });
  }
}

test("a consistent English-default tree passes", () => {
  const r = run();
  assert.equal(r.status, 0, r.out);
});

test("comments and blank lines inside the language lists are allowed", () => {
  const r = run({
    "sushi-config.yaml": CONFIG.replace("    - de\n", "    # German\n\n    - de # translation\n"),
  });
  assert.equal(r.status, 0, r.out);
});

test("i18n-default-lang other than en fails", () => {
  const r = run({ "sushi-config.yaml": CONFIG.replace("i18n-default-lang: en", "i18n-default-lang: fr") });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /i18n-default-lang is not 'en'/);
});

test("an extra language after a comment line in i18n-lang fails", () => {
  const r = run({ "sushi-config.yaml": CONFIG.replace("    - de\n", "    - de\n    # more\n    - fr\n") });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /i18n-lang must list exactly 'de'/);
});

test("an extra translation source fails", () => {
  const r = run({
    "sushi-config.yaml": CONFIG.replace(
      "    - input/translations/de\n",
      "    - input/translations/de\n    # more\n    - input/translations/fr\n",
    ),
  });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /translation-sources must list exactly/);
});

test("a tracked file in the English translation folder fails", () => {
  const r = run({ "input/translations/en/pagecontent/a.md": PAGE });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /git tracks files under/);
});

test("a German twin without its header fails", () => {
  const r = run({ "input/translations/de/pagecontent/a.md": "Deutsche Seite.\n" });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /header 'German translation of the English default page input\/pagecontent\/a.md.' missing/);
});

test("a header naming another file with the same prefix fails", () => {
  const r = run({
    "input/translations/de/pagecontent/a.md": TWIN.replace("input/pagecontent/a.md.", "input/pagecontent/a.mdx."),
  });
  assert.equal(r.status, 1, r.out);
});

test("the header sentence in the body instead of a comment fails", () => {
  const r = run({
    "input/translations/de/pagecontent/a.md":
      "See the German translation of the English default page input/pagecontent/a.md. here.\n",
  });
  assert.equal(r.status, 1, r.out);
});

test("a German twin without an English source fails", () => {
  const r = run({ "input/translations/de/pagecontent/b.md": TWIN });
  assert.equal(r.status, 1, r.out);
  assert.match(r.out, /German twin without English source input\/pagecontent\/b.md/);
});

test("prose that calls German the default language fails", () => {
  const r = run({ "README.md": "German is the default language of this guide.\n" });
  assert.equal(r.status, 1, r.out);
});
