# Recipe: cut a release (module — CalVer)

**Goal.** Release a version of this module using the MII **CalVer** Module
Release Workflow.

**Prerequisites.** The module builds green on `dev` — nothing is built from
`main` before the release merge, and the release itself is built from its
tag. See [release.md](../release.md)
for the step-by-step mapping to the MII wiki's Module Release Workflow.

## Steps

0. **Version comparison: effective only once the canonical serves `package-list.json`.**
   The IG Publisher reads the version history from there, and the MII website
   answers 404 for it (only the `github.io` publication site serves it).
   `sushi-config.yaml` sets `version-comparison: "2026.0.1"`; move it to the
   previous final release when one is published, except for a release that only
   corrects a package (`2027.0.1` keeps `2026.0.1`). Link the delta at
   `comparison-v<previous>/index.html` from the new version's changelog
   section only if the build output contains it; both prerequisites are in
   [release.md § 2](../release.md#2-update-the-version--human).
1. **Pick the CalVer version** `YYYY.n.n` per the MII scheme (e.g. `2027.0.0`; the
   first number is the release-sequence year). Confirm against the
   [Module Release Workflow wiki page](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow).
2. **Bump the version and the dates everywhere they appear** — the full file
   list is in [release.md § 2](../release.md#2-update-the-version--human):
   `sushi-config.yaml` (`version:`, `date:`, the `package-source` version, the
   sequence year, the approval date), `package.json`, `publication-request.json`,
   the version literals in `input/fsh/common/Version.fsh` and
   `input/fsh/rulesets/meta-profile.fsh`, the `CRMIApprovalDate` call sites, and
   the narrative pages plus their German mirrors. Do this on a
   `release/vYYYY.n.n` branch (e.g. `release/v2027.0.0`) → PR → `dev` — the
   `release/**` name is what makes the convention check run in strict release
   mode (an unresolved placeholder, an undecided optional page or a leftover
   review marker fail there, not on a `feat/*` branch). While you are in the
   pages, sweep both trees for unresolved authoring prompts —
   `grep -rn '\[TODO' input/pagecontent input/translations` must come back
   empty; the translated pages render at `/en/` and ship whatever is left in
   them.
3. **Promote `dev → main`** with a merge commit.
4. **Tag** the release on `main`: `git tag v2027.0.0 && git push origin v2027.0.0`
   (the tag pattern the `module-release.yml` workflow listens for).
5. `module-release.yml` then **builds** and creates a **draft GitHub
   Release** (a version containing `-`, such as a release candidate, as a
   prerelease). It attaches no package.
6. **Dry-run the publication on the tag before you publish the draft:** run
   `go-publish.yml` from `main` with `release_ref` = the tag and
   `publish:false` — plus `publication_date` when the merge, the tag and the
   publication fall on different days
   ([release.md § 5a](../release.md#5a-dry-run-the-formal-publication-on-the-tag--human)).
   If it fails, fix the cause via `dev` → `main` and tag again (see the table
   below). Once it passes, **a human reviews and publishes the draft** —
   publishing is what fires the MII Zulip announcement (topic *Releases*).
7. **Production publication is a separate, human step:** run `go-publish.yml`
   from `main` again, now with `publish:true`. The `publication` environment
   holds the run until the maintainer approves it and accepts runs from
   `main` only. For Release 2027 the exported `ig-registry.patch` is not
   submitted ([release.md](../release.md#release-2027-the-transition-rule)).
8. **Distribute the package that run published:** download `package.tgz` from
   the IG website, check it with `scripts/check-publication-package.mjs`, attach
   it to the GitHub Release and have this file uploaded to Simplifier (Release
   2027: by the TF KDS) —
   [release.md § 9](../release.md#9-distribute-the-package--human-simplifier-tf-kds-release-2027).
   Never distribute the package from the `module-release.yml` build.

## Expected result

A `v2027.0.0` tag, a published GitHub Release — the Zulip announcement (if the
key is set) fired on publishing — and, after the approved `publish:true` run,
the IG website at its versioned path and its `package.tgz` on the release and
on Simplifier. **No SemVer
tag.**

## Common errors & fixes

| Symptom | Cause | Fix |
| --- | --- | --- |
| Workflow did not trigger | Tag does not match `vYYYY.n.n` | Use the CalVer tag pattern |
| `convention-check` red on the release branch: M8 | The template's demonstration page `rendering-artifacts.md` reappeared (it was removed during the migration) | Remove it again — the check's message lists every file |
| `convention-check` red on the release branch: M9 | Optional (0..1) pages still carry their `OPTIONAL-PAGE` banner | Decide each one — keep (delete the banner in both languages) or remove per [optional-pages.md](../optional-pages.md) |
| `convention-check` red on the release branch: M11 | An `ILLUSTRATIVE-EXAMPLE` block from the template is present | Delete the example box + its marker comment in both languages; write the module's own aspects or adopt the section's default text |
| `convention-check` red on the release branch: M13 | A `TODO:REVIEW` marker or a `DERIVED` review box is still in a narrative source | Adjudicate it — apply, change or drop the text, then delete the marker in both languages |
| `go-publish` published for real unexpectedly | `publish:true` was set | Keep it `false`; only a human sets it true, once, deliberately |
| `go-publish` dry run fails on the tag | Something the build or publication mode rejects (rows below) | Do not publish the draft. Fix it on a branch → `dev` → `main`; then `gh release delete <tag> --cleanup-tag --yes`, `git tag -d <tag>`, tag the new `main` commit and push the tag again |
| `go-publish`: *Publication date … does not match sushi-config.yaml date …* | Without `publication_date` the run takes the commit date of the tagged commit | Pass `publication_date` (the `date:` of `sushi-config.yaml`), the same in both runs |
| `go-publish`: *The page doesn't start with the content security policy* | The IG template in use carries a base template older than `fhir2.base.template` 1.1.x | IG template `ig-template-mii-kds` 1.4.2 or later together with IG Publisher 3.0.10 or later |
| `check-publication-package.mjs`: *url is "file://…"* or *notForPublication is set* | The file comes from the `module-release.yml` build | Download the package from the IG website (release.md § 9) |
| `publish:true` run waits or is rejected at *Authorize production publication* | The `publication` environment needs the maintainer's approval and accepts runs from `main` only | Approve the run; start it from `main` |
| Zulip not posted | `ZULIP_API_KEY` absent | Expected — the job skips with a notice; add the secret to enable |

> **Why CalVer and not SemVer here:** the module and the template tooling have
> different release authorities. The MII CalVer process is this module's single
> source of release truth; a second, commit-driven versioning tool would produce
> conflicting tags. See [workflows.md](../workflows.md) and
> [release.md](../release.md).
