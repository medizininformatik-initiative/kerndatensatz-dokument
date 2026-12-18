import assert from "node:assert/strict";
import { execFileSync, spawnSync } from "node:child_process";
import { mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";

import { expectedFrom, findProblems } from "./check-publication-package.mjs";

const here = dirname(fileURLToPath(import.meta.url));
const read = (name) => readFileSync(join(here, "..", name), "utf8");
const expected = expectedFrom(JSON.parse(read("publication-request.json")), read("sushi-config.yaml"));

test("accepts the package of go-publish", () => {
  assert.deepEqual(findProblems({ ...expected }, expected), []);
});

test("rejects the package of a plain build", () => {
  const manifest = { ...expected, url: "file:///home/runner/work/x/x/output", notForPublication: true };
  const problems = findProblems(manifest, expected);
  assert.equal(problems.length, 2);
  assert.match(problems[0], /^url is "file:/);
  assert.match(problems[1], /^notForPublication/);
});

test("rejects a missing url and another version", () => {
  assert.match(findProblems({ ...expected, url: undefined }, expected)[0], /^url/);
  assert.match(findProblems({ ...expected, version: "2026.0.1" }, expected)[0], /^version/);
});

test("takes an explicit version into the expected url", () => {
  const request = { "package-id": "a.b", version: "2027.0.1", path: "https://example.org/ig/2027.0.1" };
  const result = expectedFrom(request, "canonical: https://example.org/fhir # comment\n", "2027.0.0");
  assert.equal(result.version, "2027.0.0");
  assert.equal(result.url, "https://example.org/ig/2027.0.0");
  assert.equal(result.canonical, "https://example.org/fhir");
});

test("the command line reads the archive and sets the exit code", () => {
  const dir = mkdtempSync(join(tmpdir(), "publication-package-"));
  try {
    mkdirSync(join(dir, "package"));
    const run = (manifest) => {
      writeFileSync(join(dir, "package", "package.json"), JSON.stringify(manifest));
      execFileSync("tar", ["-czf", join(dir, "p.tgz"), "-C", dir, "package/package.json"]);
      return spawnSync(process.execPath, [join(here, "check-publication-package.mjs"), join(dir, "p.tgz")]).status;
    };
    assert.equal(run(expected), 0);
    assert.equal(run({ ...expected, notForPublication: true }), 1);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
