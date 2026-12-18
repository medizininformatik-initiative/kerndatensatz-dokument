import assert from "node:assert/strict";
import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import test from "node:test";

import { readTranslationLangs, runChecks } from "./module-check.mjs";

const SUSHI = `version: 2027.0.0 # comment
dependencies:
  # a comment inside the block
  de.basisprofil.r4: 1.6.0
parameters:
  i18n-default-lang: en
  i18n-lang:
    - de
`;
const PACKAGE = JSON.stringify({ version: "2027.0.0", dependencies: { "de.basisprofil.r4": "1.6.0" } });
const PO = 'msgid "Document"\nmsgstr "Dokument"\n';
const DATA = `${JSON.stringify({ "StructureDefinition-x": { Document: "Dokument" } }, null, 1)}\n`;

/** Run the checks on a small repository; returns the numbers that fail. */
function failing(files, release = false) {
  const root = mkdtempSync(join(tmpdir(), "module-check-"));
  const all = {
    "sushi-config.yaml": SUSHI,
    "package.json": PACKAGE,
    "input/translations/de/StructureDefinition-x.po": PO,
    "input/data/translations_de.json": DATA,
    ...files,
  };
  try {
    for (const [path, text] of Object.entries(all)) {
      if (text === null) continue;
      mkdirSync(dirname(join(root, path)), { recursive: true });
      writeFileSync(join(root, path), text);
    }
    return runChecks(root, release).filter((f) => !f.ok).map((f) => f.id.slice(0, 3));
  } finally {
    rmSync(root, { recursive: true, force: true });
  }
}

test("a consistent repository passes, also in release mode", () => {
  assert.deepEqual(failing({}), []);
  assert.deepEqual(failing({}, true), []);
});

test("M12: package.json must match version and dependencies", () => {
  const pkg = (version, dependencies) => ({ "package.json": JSON.stringify({ version, dependencies }) });
  assert.deepEqual(failing(pkg("2026.0.1", { "de.basisprofil.r4": "1.6.0" })), ["M12"]);
  assert.deepEqual(failing(pkg("2027.0.0", { "de.basisprofil.r4": "1.5.4" })), ["M12"]);
  assert.deepEqual(failing(pkg("2027.0.0", {})), ["M12"]);
  assert.deepEqual(failing(pkg("2027.0.0", { "de.basisprofil.r4": "1.6.0", extra: "1.0.0" })), ["M12"]);
  assert.deepEqual(failing({ "package.json": null }), ["M12"]);
});

test("M13: review markers fail only in release mode, in both languages", () => {
  for (const path of ["input/pagecontent/a.md", "input/intro-notes/b.md", "input/translations/de/pagecontent/a.md"]) {
    for (const marker of ["<!-- TODO:REVIEW -->", "<!-- DERIVED: x -->"]) {
      assert.deepEqual(failing({ [path]: `text\n${marker}\n` }), []);
      assert.deepEqual(failing({ [path]: `text\n${marker}\n` }, true), ["M13"]);
    }
  }
});

test("M14: the derived translation data must match the .po files", () => {
  assert.deepEqual(failing({ "input/data/translations_de.json": "{}\n" }), ["M14"]);
  assert.deepEqual(failing({ "input/data/translations_de.json": null }), ["M14"]);
});

test("readTranslationLangs reads i18n-lang", () => {
  assert.deepEqual(readTranslationLangs(SUSHI), ["de"]);
  assert.deepEqual(readTranslationLangs("parameters:\n  excludexml: false\n"), []);
});
