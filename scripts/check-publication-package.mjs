#!/usr/bin/env node
// Check that a package.tgz is the one go-publish.yml published, before it goes
// to a package registry or onto a GitHub Release.
//
// WHY THIS EXISTS: the IG Publisher marks the package of a plain build
// (`-ig ig.ini`, as in module-release.yml) with a `file://` url and
// `notForPublication: true`. Only `-go-publish` writes the publication url.
// 2027.0.0-rc.1 and 2027.0.0 reached Simplifier as build packages, and a
// published package version cannot be replaced there.
//
// Usage: node scripts/check-publication-package.mjs <package.tgz> [version]
// The expected package id, version and url come from publication-request.json,
// the canonical from sushi-config.yaml. `version` overrides the version for a
// package published earlier. Exit code 1 if anything differs.
import { execFileSync } from "node:child_process";
import { readFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

export function expectedFrom(request, sushiConfig, version) {
  const canonical = sushiConfig.match(/^canonical:\s*["']?([^"'\s#]+)/m)?.[1];
  if (!canonical) throw new Error("sushi-config.yaml has no canonical");
  const wanted = version || request.version;
  const base = request.path.replace(/\/[^/]*$/, "");
  return { name: request["package-id"], version: wanted, canonical, url: `${base}/${wanted}` };
}

export function findProblems(manifest, expected) {
  const problems = [];
  for (const key of ["name", "version", "canonical", "url"]) {
    if (manifest[key] !== expected[key]) {
      problems.push(`${key} is ${JSON.stringify(manifest[key])}, expected ${JSON.stringify(expected[key])}`);
    }
  }
  if (manifest.notForPublication) {
    problems.push("notForPublication is set: this is the package of a plain build, not of go-publish.yml");
  }
  return problems;
}

function main([archive, version]) {
  if (!archive) {
    console.error("Usage: check-publication-package.mjs <package.tgz> [version]");
    return 2;
  }
  const root = join(dirname(fileURLToPath(import.meta.url)), "..");
  const expected = expectedFrom(
    JSON.parse(readFileSync(join(root, "publication-request.json"), "utf8")),
    readFileSync(join(root, "sushi-config.yaml"), "utf8"),
    version,
  );
  const manifest = JSON.parse(
    execFileSync("tar", ["-xzOf", archive, "package/package.json"], { encoding: "utf8" }),
  );
  const problems = findProblems(manifest, expected);
  for (const problem of problems) console.error(`::error::${archive}: ${problem}`);
  if (problems.length) return 1;
  console.log(`${expected.name}#${expected.version} is the publication package (${manifest.url}).`);
  return 0;
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  process.exitCode = main(process.argv.slice(2));
}
