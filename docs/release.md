# Releasing this module (MII CalVer — the reference)

This page is the **reference** for how this module is released. It maps the
automation in
[`.github/workflows/module-release.yml`](../.github/workflows/module-release.yml)
one-to-one onto the MII
**[Module Release Workflow](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow)**
(the authoritative wiki page), and says plainly which steps are **automated** and
which are **human-gated**.

> **Who is this for:** a maintainer who wants to cut a version. New to the
> repository? Start with the [README](../README.md) and
> [concepts.md](concepts.md) first.

> The click-by-click walkthrough lives in the companion recipe
> `docs/recipes/cut-a-release.md`. Read this page once to understand the model;
> follow the recipe each time you release.

---

## The one hard rule: CalVer here — and no second release mechanism

- **This module** is released **only** with **CalVer `YYYY.n.n`** via the **MII
  Module Release Workflow** — the tag-driven, human-gated automation described
  below.
- **The template repos** (`ig-template-mii-kds` and `mii-kds-module-template`)
  release *themselves* with SemVer. That is *tooling* versioning; it lives on
  those repos and must never be wired into this one.

> **Why the hard boundary:** two release systems on one repo corrupt the version
> history — SemVer automation here would auto-cut tags that fight the MII CalVer
> process. One repo, one release mechanism. This repository therefore carries
> only `module-release.yml`, `go-publish.yml`, `publish-simplifier.yml` and the
> preview workflow; the template's own release automation was removed by the first-run bootstrap.

### CalVer format

`YYYY.n.n` — for example `2027.0.0`, then `2027.0.1` for a patch in the same
sequence, then `2028.0.0` for the next annual sequence. A pre-release adds a
suffix: `2027.0.0-rc.1`, `2027.0.0-draft.1` (valid SemVer prerelease
identifiers; the module-release workflow marks any tag containing `-` as a
prerelease, and the preview build labels itself `2027.0.0-draft.1` this way).

- **Tag** = the version prefixed with `v`: `v2026.0.1` (the basis precedent —
  `kerndatensatz-basis` tags `v2026.0.0` / `v2026.0.1` on `main`).
- The release automation triggers on the tag glob `v[0-9]+.[0-9]+.[0-9]+*`
  (exactly the pattern `kerndatensatz-basis` uses).

---

## Release 2027: the transition rule

For Release 2027 the wiki page
[Module Release Workflow](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow)
sets a transition rule; after the transition each module releases on its own
through the release workflow again. For this module it means:

- **The TF KDS (MII Taskforce Kerndatensatz) publishes the package.** It
  uploads the module packages to Simplifier centrally with the Simplifier CLI;
  the Simplifier package release page (wiki step 6) is not used. The file to
  upload is the one `go-publish.yml` published on the IG website (step 9).
- **The IG website is still published here**, with the gated `go-publish.yml`
  (steps 5a and 8). Its exported `ig-registry.patch` is not submitted for this
  release: only the Base and Soziodemographische Daten modules release
  directly into the FHIR IG registry.
- **A release candidate came first.** `2027.0.0-rc.1` was tagged on
  2026-12-17 (tag `v2027.0.0-rc.1`; `module-release.yml` drafted it as a
  prerelease because the version contains `-`). The final `2027.0.0`
  followed on 2026-12-18.
- **`2027.0.1` replaces the package of `2027.0.0`.** The maintainer had uploaded
  the packages of `2027.0.0-rc.1` and `2027.0.0` from the GitHub Release. Those
  came from the plain build of `module-release.yml`, which the IG Publisher
  marks with a `file://` url and `notForPublication: true`. Since `2027.0.1`
  that workflow attaches no package, and step 9 checks the file.
- **Version comparison against `2026.0.1` is configured** but takes effect
  only once the canonical serves `package-list.json` at build time (see the
  note in step 2); `2027.0.0-rc.1` was built without it.
- **`go-publish.yml` takes its pins from the branch it is started from.**
  Start it from `main` after the release merge, so the publication uses the
  same toolchain as the release build.

---

## What is automated vs. human-gated (at a glance)

| Release step | Who | Where |
| --- | --- | --- |
| Prepare the release branch, bump the version, open the PR, merge | **Human** | your machine + GitHub |
| Reusable FHIR validation on the release PR (error gate) | Automated | `validation.yml` |
| Push the CalVer tag | **Human** | `git push origin v2026.0.1` |
| Build the IG from the tagged commit (buildability gate) | Automated | `module-release.yml` → `build` |
| Create the **draft** GitHub Release with generated notes | Automated | `module-release.yml` → `release` |
| Dry run of the formal publication on the tag (`publish = false`) | **Human** | `go-publish.yml` (manual) |
| Edit notes, **publish** the draft | **Human** | GitHub Releases |
| Announce the published release on the MII Zulip (topic `Releases`) | Automated | `module-release.yml` → `notify_zulip` |
| Formal FHIR publication of the IG website (`publish = true`, started from `main`) | **Human**, approved by the maintainer in the `publication` environment | `go-publish.yml` (manual) |
| Check the published `package.tgz` and attach it to the GitHub Release | **Human** | your machine |
| Release 2027: upload that package to Simplifier | **TF KDS** | Simplifier CLI |

> **Why a *draft* release, not a published one:** the automation cuts a draft so
> a human always reviews the notes and dry-runs the formal publication before anything goes public. Publishing is the deliberate
> human act that fires the announcement.

> **Why the build gate:** a tag that does not build never becomes a release, and
> the build captures `package.tgz` as a workflow artifact. QA *counts* are
> reported but not required to be zero — the intended error gate is the
> reusable validation workflow, which runs on every PR. Its Java job reads the
> repo-root `package.json` (the FHIR package manifest); this module ships one,
> and the convention check (M12) holds its version and dependency map equal to
> `sushi-config.yaml`.

---

## Step by step, mapped to the MII Module Release Workflow

The headings below match the wiki's numbered steps. This template is
**IG-Publisher-native** (it builds with SUSHI + the HL7 IG Publisher, not the
Simplifier bake pipeline), so the Simplifier-specific wiki sub-steps are replaced
by the IG-Publisher / `go-publish.yml` path — noted inline where they differ.

### 1. Create the release branch — *human*

```bash
git checkout dev
git pull origin dev
git checkout -b release/v2026.0.1   # release/** arms the strict convention check
```

> **Why off `dev`, not `main`:** this template uses the `dev` → `main` branching
> model (see `CONTRIBUTING.md`). Release preparation happens on a short-lived
> branch off `dev`; the release itself is the `dev` → `main` promotion. (The wiki
> branches off `main` because the reference modules use a single-branch model —
> the branch names differ, the intent is identical.)

### 2. Update the version — *human*

> **Version comparison: not possible yet.** The IG Publisher compares with a
> previous version only through `<canonical>/package-list.json`, here
> `https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/package-list.json`.
> The MII website answers 404 there, as it does for the other MII modules
> (Meta 2027.0.0 included; checked 2026-12-17); only the publication site on
> `github.io` serves the file. `sushi-config.yaml` already sets
> `version-comparison: "2026.0.1"` (one scalar value: the toggle and the seed
> script handle only that form), so the comparison appears in the first build
> after the canonical serves the file — for example through a redirect to the
> `github.io` copy, which only the operator of the MII website can set up.
> `scripts/seed-comparison-cache.sh` places the previous package in the cache
> from the *published* GitHub Release (asset `<package-id>-<version>.tgz`, or
> `package.tgz`; draft releases are not visible to it). Without such an asset,
> the publisher loads the version from the FHIR package registry, where 2026.0.1
> and the ballot packages are. Link the report from the
> changelog only after checking that the build output contains
> `comparison-v2026.0.1/`. The build then publishes a machine-generated delta at
> `comparison-v<previous>/index.html` and annotates changed elements on the
> artifact pages — link that report from the version's changelog section,
> next to the prose explanation of any breaking change.

> **What the convention check hard-fails on a `release/**` branch.** The
> template's demonstration page (`rendering-artifacts.md`) must be absent — it
> was removed during the migration, so **M8** passes here. Any page still
> carrying its `OPTIONAL-PAGE` banner fails **M9** until it is kept or removed
> per [optional-pages.md](optional-pages.md); any leftover illustrative-example
> block fails **M11**; and any `TODO:REVIEW` marker or `DERIVED` review box left
> in a narrative source fails **M13**. All four report (green) on development
> branches and fail only on a release branch, so nothing undecided ships
> silently.

Bump the CalVer version everywhere it appears. The wiki's file list names
Simplifier's `guide.yaml`, which is not present here; the surface in this
repository is:

- **`sushi-config.yaml`**
  - `version:` — the module version (e.g. `version: "2026.0.1"`).
  - `status:` and `releaseLabel:` — the guide's status and release label.
    `2027.0.0-rc.1` shipped `draft` and `Release`; the final `2027.0.0` takes
    `active` (as Base and Meta 2027.0.0) and keeps `Release` (as Base
    2027.0.0).
    Decide both for each release. The artifacts take the status from
    `input/fsh/common/Status.fsh`; the example scenario
    `input/fsh/examples/alzheimer/mii-exs-dokument-nlp-pipeline.fsh` sets its
    own `status` literal.
  - the `package-source` extension's `version` sub-extension (`valueString`) —
    keep it equal to `version`.
  - the sequence `start:` year — the `YYYY` part (e.g. `2026`).
  - `date:` — the ISO publication date (`YYYY-MM-DD`). `go-publish.yml`
    hard-fails when it does not equal the publication date (its
    *Validate release input and publication request* step, in the dry run
    too). The publication date is the run's `publication_date` input or, left
    blank, the commit date of the tagged commit. When the release merge, the
    tag and the publication fall on different days, pass `publication_date`
    explicitly — the same day in the dry run and in the publication run.
  - the `resource-approvalDate` extension's `valueDate` — the date *this*
    release was approved by whoever governs your module (for a KDS module, its
    responsible MII body). If no formal approval step applies, use the date you
    decided to release and say so in `input/pagecontent/metadata.md` (and its
    German mirror): the extension records an approval date, it does not create
    an approval process.
- **`publication-request.json`**
  - `version` — the CalVer version.
  - `path` — ends in the version (`.../<version>`); update it too.
  - `status` — the publication status of this release: `ballot` for
    `2027.0.0-rc.1`, `release` for the final `2027.0.0` (as Base and Meta
    2027.0.0).
  - `mode` — keep `milestone` (as today): the staged-publication check in
    `go-publish.yml` expects the new version to become the current one
    (`current` in `package-list.json`, `milestone` in `package-registry.json`),
    and a `working` release does not.
  - `sequence` — the `YYYY` sequence year.
  - `desc` — a one-line human description of *this* release.
  - `first` — set to `true` only for a module's very first release; set it to
    `false` for every release after that.
- **`package.json`** (the root FHIR package manifest the MII reusable Java
  validation reads) — `version` and the `dependencies` map must match
  `sushi-config.yaml`; the convention check asserts it (M12).
- **`.github/ISSUE_TEMPLATE/bug-report.yml`** — the version placeholder.
- **The version literals in FSH**, so an unbumped literal does not ship
  artifacts pointing at the previous release:
  - `input/fsh/common/Version.fsh` — the `Version` / `PR_CS_VS_Version`
    rule sets (`version` / `^version`).
  - `input/fsh/rulesets/meta-profile.fsh` — `meta.profile[+] = "{canonical}|<version>"`
    (not inserted in this module yet; keep it in step).
  See [`input/fsh/rulesets/README.md`](../input/fsh/rulesets/README.md) for the
  rule-set overview.
- **`qc/custom.rules.yaml`** — the `version-filled` rule accepts exactly one
  version (`version in ('<version>')`).
- **`input/pagecontent/metadata.md`** and its translated twin — besides the
  version, the *Resource Approval Date* row prints the approval date; keep it
  equal to the `resource-approvalDate` extension.
- **Repository texts** — the current version in `README.md`, in `AGENTS.md`
  (*What this repository is*) and in the *Module literals* table of
  `input/fsh/rulesets/README.md`, and the `release_ref` default of
  `.github/workflows/go-publish.yml` (the tag its run form proposes).
- **`fsh-generated/`** — committed on purpose (see `.gitignore`): run
  `sushi .` after the bump and commit the result.
- **Approval-date call sites** — every `insert CRMIApprovalDate(<date>)` in
  `input/fsh/` (none in this module yet: the approval date comes from the
  `resource-approvalDate` extension in `sushi-config.yaml`). `crmi.fsh` takes
  the date at the call site, so bumping the rule set is not enough.
- **The narrative pages** — `index.md`, `changes.md`, `metadata.md` and
  `version-history.md`, and their German mirrors under
  `input/translations/de/pagecontent/`, print the version in prose.

> **Why keep the three `sushi-config.yaml` spots in sync:** the metadata
> contract asserts only that `version:` itself is CalVer (M6 in
> `scripts/convention-check.mjs`). **Nothing compares the embedded copies** —
> the `package-source` version, the sequence year and the ruleset literals are
> re-read by hand, or extend `scripts/convention-check.mjs` to assert them
> against `sushi-config.yaml`.

> **Terminology & release notes:** author the module's changelog in the IG's
> release-notes page (`input/pagecontent/…`). Terminology is selected
> automatically by the build (SU-TermServ when the client certificate secret is
> present, else the fallback `https://tx.fhir.de/fhir` of HL7 Deutschland) — see
> [`docs/maintenance.md`](./maintenance.md) and the workflow header.

### 3–4. Open the release PR and pass validation — *human + automated*

```bash
git add -A
git commit -m "chore: prepare release v2026.0.1"
git push origin release/v2026.0.1
```

Open a PR from `release/v2026.0.1` into `dev` (then promote `dev` → `main` per
`CONTRIBUTING.md`). The **reusable FHIR validation workflow** (`validation.yml`) runs on the
PR and is the authoritative error gate (the wiki's `DOTNET_FHIR_VALIDATION` /
`JAVA_FHIR_VALIDATION`). Wait for it to pass before merging.

> **Why validate before tagging:** the tag drives release creation, and moving
> it means deleting the draft release and tagging again (step 5a). Catch FHIR
> errors on the PR, not after the tag is public.

### 5. Merge, then tag — *human triggers, automation reacts*

After the release reaches `main`:

```bash
git checkout main
git pull origin main
git tag v2026.0.1
git push origin v2026.0.1
```

Pushing the tag triggers **`module-release.yml`** (automated):

- the **`build`** job builds the IG (pinned SUSHI + IG Publisher, terminology
  auto-selected) and uploads `package.tgz` + the QA report as the
  `module-release-build` artifact;
- the **`release`** job then creates a **draft** GitHub Release named for the tag,
  with GitHub's auto-generated notes plus a body template to fill in (a version
  containing `-` becomes a prerelease). It attaches no package: the one from
  this build is not meant for publication (step 9).

> **The `guard` job:** it detects unreplaced `{{…}}` placeholders and skips every
> downstream job with a `::notice`. In this module the placeholders are filled,
> so the guard passes and the release path runs for real.

### 5a. Dry-run the formal publication on the tag — *human*

Not a wiki step. Before you publish the draft (step 7), run
[`.github/workflows/go-publish.yml`](../.github/workflows/go-publish.yml)
from `main` on the tag with **`publish = false`** — a **complete dry run**
(build + stage + validate, nothing written anywhere):

```bash
gh workflow run go-publish.yml --ref main \
  -f release_ref=v2026.0.1 -f publish=false   # plus -f publication_date=YYYY-MM-DD, see step 2
```

(or Actions → **"Publish release with IG Publisher"** → **Run workflow**). Review
the run summary, the QA counts and the `publication-review` artifact. The dry
run runs the same checks as the publication, including the ones only
publication mode runs, which no preview build shows:

- that `release_ref` is a tag, that the version is not yet in the published
  history, and that `date:` equals the publication date (step 2);
- **the content security policy:** `-go-publish` stops on a page that does not
  start with the Content-Security-Policy meta tag (*The page doesn't start
  with the content security policy*). The meta tag comes from the base
  template `fhir2.base.template` 1.1.x, which the IG template
  `ig-template-mii-kds` carries from 1.4.2 on and which needs IG Publisher
  3.0.10 or later — so a release needs both.

**If the dry run fails, do not publish the draft.** Fix the cause on a branch
→ `dev` → `main`, then delete the draft release and the tag and tag the new
`main` commit again; `module-release.yml` drafts the release anew:

```bash
gh release delete v2026.0.1 --cleanup-tag --yes   # the draft and the remote tag
git tag -d v2026.0.1
git checkout main && git pull origin main
git tag v2026.0.1 && git push origin v2026.0.1
```

> **Why before publishing:** publishing the draft announces the release on the
> MII Zulip, and a tag that has been announced should not move any more.

### 6. Package publishing — *after step 8*

The wiki's Simplifier "bake pipeline" step has no counterpart here: the IG
Publisher builds the package. The package that may be distributed exists only
once `go-publish.yml` has published the IG website (step 8), so this happens in
[step 9](#9-distribute-the-package--human-simplifier-tf-kds-release-2027).

### 7. Finalize and publish the GitHub Release — *human*

Only once the dry run (step 5a) has passed:

1. Open the **draft** release the automation created.
2. Edit the notes; remove the `<!-- DELETE START/END -->` blocks.
3. Change the release from **draft** to **published**.

Publishing fires the **`notify_zulip`** job (automated): it posts to the MII
Zulip organisation, stream `MII-Kerndatensatz`, **topic `Releases`**.

> **Why topic `Releases` (not `Template Releases`):** `Releases` is the **module**
> topic; the *template repos* announce their tooling releases under
> `Template Releases`. Keeping the two topics apart keeps the module and tooling
> streams legible in chat too.

> **The announcement key:** `notify_zulip` maps `secrets.ZULIP_API_KEY`
> to an env var; when the key is absent the job **skips with a `::notice`, it
> never fails the release**. A human adds the key once (MII bot
> `kds-github-bot@mii.zulipchat.com`).

### 8. Formal FHIR publication — *human*

The release is now visible on GitHub, but the IG website is **not yet formally
published**. Do that through the gated
[`.github/workflows/go-publish.yml`](../.github/workflows/go-publish.yml) — the
workflow of the dry run in step 5a, now for real:

1. Actions → **"Publish release with IG Publisher"** → **Run workflow** from
   **`main`**: `release_ref = v2026.0.1`, **`publish = true`**, and the same
   `publication_date` as in the dry run if you passed one there.
2. The run waits for the maintainer's approval in the `publication`
   environment, which accepts runs started from `main` only. (The workflow
   takes its toolchain pins from the branch it is started from, not from the
   tag — one more reason to start both runs from `main`.)
3. After the approval it commits `gh-pages` and deploys. The FHIR IG Registry
   change is exported as `ig-registry.patch` for a **human-submitted**
   upstream PR; it is never pushed automatically. For Release 2027 it is not
   submitted ([the transition rule](#release-2027-the-transition-rule)).

> **Why go-publish stays fully manual:** formal publication is
> irreversible in practice and touches the public FHIR ecosystem. `module-release.yml`
> only *points at* go-publish (in the release notes and the job summary) — it
> never dispatches it. The maintainer owns the decision to publish, every time.

### 9. Distribute the package — *human; Simplifier: TF KDS (Release 2027)*

Only after the publication run of step 8. The IG Publisher produces two
different packages for a release:

| Package | `url` in `package.json` | `notForPublication` | Use |
| --- | --- | --- | --- |
| `<IG website>/<version>/package.tgz` from `go-publish.yml` | the version's address | not set | **everywhere** |
| `module-release-build` artifact from `module-release.yml` | `file://…` | `true` | never distribute |

1. Download the published package and check it. The script compares id, version,
   canonical and `url` with `publication-request.json` and `sushi-config.yaml`
   and rejects a build package:

   ```bash
   curl -fsSLO https://medizininformatik-initiative.github.io/kerndatensatz-dokument/2026.0.1/package.tgz
   node scripts/check-publication-package.mjs package.tgz   # must exit with 0
   ```

2. Attach it to the GitHub Release under exactly this name. The version
   comparison of later releases fetches it from there:

   ```bash
   gh release upload v2026.0.1 package.tgz
   ```

3. Upload **this file** to Simplifier. For Release 2027 the TF KDS does that;
   give them the website address of the package and agree on who uploads,
   because a version on Simplifier cannot be replaced or removed afterwards,
   only unlisted. If the upload is yours, there are two ways:
   - Actions → **"Publish package to Simplifier"**
     ([`publish-simplifier.yml`](../.github/workflows/publish-simplifier.yml))
     → **Run workflow** from `main`. It downloads and checks the published
     package itself and waits for the approval in the `publication`
     environment. It needs the Simplifier secrets
     ([secrets.md](secrets.md#simplifier-login)).
   - [Firely Terminal](https://docs.fire.ly/projects/Firely-Terminal/) with a
     Simplifier account that has a licence and rights on the package:

     ```bash
     fhir login                         # asks for the Simplifier e-mail and password
     fhir publish-package package.tgz   # no --team: the package id already exists
     ```

### Post-release checklist (from the wiki)

- [ ] Verify the release is visible on GitHub.
- [ ] Run `go-publish` with `publish = true` (the dry run ran before step 7).
- [ ] Submit the IG-registry PR from `ig-registry.patch` — not for Release 2027.
- [ ] Attach the checked package to the GitHub Release (step 9).
- [ ] Once the package is on Simplifier, download it from there
      (`https://packages.simplifier.net/<package id>/<version>`) and run
      `scripts/check-publication-package.mjs` on it.
- [ ] Announce to any other relevant stakeholders.
- [ ] Update the MII
      [CDS Modules version overview](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/%C3%9Cbersicht-%C3%BCber-Versionen-der-Kerndatensatz%E2%80%90Module).

---

## Toggles

The release automation honours two repo-variable switches (unset = the default
shown; set the variable to flip it):

| Variable | Default | Effect |
| --- | --- | --- |
| `ENABLE_MODULE_RELEASE` | ON | gates the `build` + `release` jobs; set to `false` to disable the automated release path |
| `ENABLE_ZULIP_ANNOUNCE` | ON | gates the `notify_zulip` job; set to `false` to disable the MII announcement |

> **Toggles never override the gates:** even with everything enabled, `go-publish`
> stays manual and its `publish` input defaults to `false`. The full
> workflow inventory and every toggle is listed in `docs/workflows.md`.

---

## See also

- The workflow itself:
  [`.github/workflows/module-release.yml`](../.github/workflows/module-release.yml)
  (header comment documents purpose, triggers, toggles, and the gates).
- The gated publication workflow:
  [`.github/workflows/go-publish.yml`](../.github/workflows/go-publish.yml).
- The click-by-click recipe: `docs/recipes/cut-a-release.md` (companion to this
  reference).
- Dependency & vulnerability cadence: [`docs/maintenance.md`](./maintenance.md).
- The authoritative source: the MII
  [Module Release Workflow](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow)
  wiki page — MII conventions win; if this page and the wiki ever conflict,
  follow the wiki and flag it.
