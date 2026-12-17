// The IG Publisher copies the intro and notes files (input/intro-notes/, and
// their translations under input/translations/<lang>/intro-notes/) into the
// output as .md files. IG Publisher 3.x flags a file whose content starts with
// '<' and whose extension gives it no type (FILE_MAY_BE_HTML): a QA warning in
// a preview build, but a hard stop in the -go-publish run. A leading HTML
// comment such as `<!-- markdownlint-disable … -->` is enough to trigger it,
// so no such file may start with '<' (after an optional byte order mark and
// whitespace).
//
// Adapted from the same test in kerndatensatz-meta.
// Run with:  node --test scripts/intro-notes.test.mjs
import { test } from "node:test";
import assert from "node:assert/strict";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const repository = fileURLToPath(new URL("../", import.meta.url));
const translations = "input/translations";

/** input/intro-notes plus input/translations/<lang>/intro-notes for every language. */
export function introNoteDirectories() {
  const languages = existsSync(`${repository}${translations}`)
    ? readdirSync(`${repository}${translations}`, { withFileTypes: true })
        .filter((entry) => entry.isDirectory())
        .map((entry) => entry.name)
        .sort()
    : [];
  const directories = ["input/intro-notes", ...languages.map((lang) => `${translations}/${lang}/intro-notes`)];
  return directories.filter((directory) => existsSync(`${repository}${directory}`));
}

/** Every .md file in the intro-notes directories, relative to the repository. */
export function introNoteFiles() {
  return introNoteDirectories().flatMap((directory) =>
    readdirSync(`${repository}${directory}`)
      .filter((name) => name.endsWith(".md"))
      .sort()
      .map((name) => `${directory}/${name}`),
  );
}

/** True when the content would be flagged as possible HTML. */
export function startsLikeHtml(content) {
  return content.replace(/^\uFEFF/, "").trimStart().startsWith("<");
}

test("startsLikeHtml detects a leading tag or comment only", () => {
  assert.equal(startsLikeHtml("<!-- markdownlint-disable MD041 -->\n\nText"), true);
  assert.equal(startsLikeHtml("\n  <div>x</div>"), true);
  assert.equal(startsLikeHtml("\uFEFF<!-- comment -->\nText"), true);
  assert.equal(startsLikeHtml("### Heading\n\n<!-- comment -->"), false);
  assert.equal(startsLikeHtml("Text\n\n<!-- comment -->"), false);
  assert.equal(startsLikeHtml("> **Note**"), false);
});

test("no intro or notes file starts with '<'", () => {
  const offenders = introNoteFiles().filter((file) =>
    startsLikeHtml(readFileSync(`${repository}${file}`, "utf8")),
  );
  assert.deepEqual(
    offenders,
    [],
    "IG Publisher 3.x stops -go-publish on these (FILE_MAY_BE_HTML); move any leading HTML comment behind the first paragraph or heading",
  );
});
