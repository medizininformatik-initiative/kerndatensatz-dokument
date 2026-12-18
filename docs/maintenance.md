# Maintenance — dependency & vulnerability monitoring

This repo pins every dependency to a fixed version. Pinning is safe but goes
stale **silently**. Three monitoring layers actively surface available updates
and known vulnerabilities. None of them ever changes a version by itself: every
bump is a proposal that a human reviews and merges.

> **Why three layers:** each tool sees a different slice. Dependabot reads
> standard package manifests; the custom checker reads the FHIR/IG-specific
> pins Dependabot cannot see; the scanners find *known vulnerabilities* rather
> than newer versions. Only together do they cover this repo.

All of this monitoring came with the module template — the
`.github/dependabot.yml`, both workflows, the checker script and these docs —
and runs in this repository unchanged. The checker reads pins from this repo's
own files, so it reports this module's drift without any adaptation.

## The cadence at a glance

| Layer | What it watches | When | Where results land | Switch |
|---|---|---|---|---|
| **A — Dependabot** (`.github/dependabot.yml`) | GitHub Actions pins (the `mii-kds-module-template` group bumps `ci_build`, the reusable validation workflows and the script sync together) | weekly, Monday | update PRs targeting `dev`; Dependabot alerts under **Security → Dependabot** | config-file presence + repo Dependabot settings (no `vars.*` toggle — Dependabot is not a gated job) |
| **B — Version checker** (`.github/workflows/dependency-check.yml` + `scripts/check-updates.mjs`) | `de.medizininformatikinitiative.template` (from `ig.ini`), `fhir2.base.template` (transitive; local only when vendored), IG Publisher, SUSHI, Jekyll (from the `env:` block of `go-publish.yml`), the FHIR package dependencies (from `sushi-config.yaml`) | Monday 06:00 UTC + manual dispatch | one continuously-updated tracking issue **"Dependency status \<YYYYWww\>"** (label `dependencies`) + a `drift-report` workflow artifact | `vars.ENABLE_DEPENDENCY_CHECK` (ON by default) |
| **C — Security scan** (`.github/workflows/security-scan.yml`) | known vulnerabilities (OSV database), misconfigurations, committed secrets — via OSV-Scanner + Trivy `fs`; plus Trivy `image` over the dev container's digest-pinned base image (OS/base-image vulnerabilities the other scans miss) | Monday 07:00 UTC + every PR to `dev` + manual dispatch | **Security → Code scanning** (SARIF categories `osv-scanner`, `trivy-fs`, `trivy-image`) | `vars.ENABLE_SECURITY_SCAN` (ON by default) |

A disabled workflow still triggers but its jobs show as **skipped** — that is
expected, not an error.

## Where each pin lives (single source of truth)

The checker reads pins from the real files — it is never a second list to keep
in sync:

| Pin | Location |
|---|---|
| `de.medizininformatikinitiative.template` | `ig.ini` → the `template =` line. Today it is the interim repository URL (follows the template's released `main` — no version pin; the checker reports it as unpinned); the endgame is `template = de.medizininformatikinitiative.template#<version>` once published — follow [`recipes/switch-template-to-published.md`](recipes/switch-template-to-published.md) |
| `fhir2.base.template` | inside the template package (transitive) — never pinned here; it arrives with a newer `de.medizininformatikinitiative.template` |
| FHIR package dependencies (`de.basisprofil.r4`, `de.medizininformatikinitiative.kerndatensatz.meta`, `hl7.fhir.uv.crmi`, `hl7.fhir.uv.xver-r5.r4`, …) | `sushi-config.yaml` → `dependencies:` block **and** the `dependencies` map of the root `package.json` — `scripts/module-check.mjs` (M12) fails while the two differ, so bump both in the same PR |
| IG Publisher / SUSHI / Jekyll | `env:` values (`PUBLISHER_VERSION`, `PUBLISHER_SHA256`, `SUSHI_VERSION`, `JEKYLL_VERSION`) in `go-publish.yml` and `module-release.yml`. A workflow cannot read another workflow's `env:`, so the two blocks are copies and must stay identical — `scripts/toolchain-pins.test.mjs` fails the build if they drift. The checker reads `go-publish.yml`. `ig-publisher.yml` carries no tool pins: the preview build uses those of the template's `ci_build.yml` at the SHA it calls (see the template row below). **Also sweep the copy-paste block in `docs/recipes/first-build-in-devcontainer.md`** (publisher URL + jar SHA + expected `sushi --version` output) — it is covered by no test and has gone stale before |
| Jekyll gem checksum | `go-publish.yml` → `JEKYLL_GEM_SHA256` (**only** there — the release path verifies the gem bytes). **Covered by no test and not watched by the checker**: a Jekyll bump that updates both `JEKYLL_VERSION` pins but not this checksum passes every test and then fails `go-publish` at its `gem fetch … sha256sum --check` step. Recompute with `gem fetch jekyll -v <version> && sha256sum jekyll-<version>.gem` |
| Ruby (for Jekyll) | `ruby-version: "3.3"` in the `ruby/setup-ruby` step of `module-release.yml` (and of the template's `ci_build.yml`); `go-publish.yml` deliberately uses the runner's system Ruby. CI floats the patch level on purpose; the dev container exact-pins (see the dev-container row) |
| SUSHI, once more, for the reusable validation | `validation.yml` → the reusable-workflow input `SUSHI_VERSION: ${{ vars.SUSHI_VERSION \|\| '<version>' }}`. A different mechanism, so bump it in the same PR as the two `env:` blocks; the toolchain test asserts the fallback literal matches them |
| HL7 Java validator | `validation.yml` → `JAVA_VALIDATOR_VERSION: ${{ vars.JAVA_VALIDATOR_VERSION \|\| '<version>' }}`. **Not watched by the checker** — it overrides the default of the template's `ci_java_validation.yml`, so re-check it whenever the pinned template SHA moves |
| GitHub Actions | commit-SHA pins in `.github/workflows/*.yml` (with `# vX.Y.Z` comments) |
| ZTS-only packages needed transitively (`kbv.all.terminology.allergyintolerance`, `bfarm.terminologien.icdo3`, through Base) | the repository variable `ZTS_PACKAGES` (`name#version`, comma-separated) — **outside the repository and not watched by the checker**. On a Base bump, compare Base's ZTS-only dependencies with the variable and update it together with the pin ([workflows.md](workflows.md#fhir-packages-from-the-bfarm-zts)) |
| Publication support repos (`HL7/fhir-ig-history-template`, `HL7/fhir-web-templates`) | commit-SHA `ref:` pins in `go-publish.yml` **only** (the two checkout steps). **Not watched by the checker** — re-resolve by hand when preparing a release; the comment at each pin records the last resolution date |
| SU-TermServ proxy: the `medizininformatik-initiative/kerndatensatz-meta` `nginx.conf` ref **and** the nginx proxy image digest | commit-SHA / digest pins in `module-release.yml` and `go-publish.yml`. Keep the two identical, for the same reason as the toolchain pins above; nothing cross-checks these. **Not watched by the checker** — re-resolve both by hand when preparing a release. The preview build's proxy configuration and image pin sit in the template's `ci_build.yml` |
| Template reusable workflows and action (`mii-kds-module-template`: `ci_build.yml`, `ci_dotnet_validation.yml`, `ci_java_validation.yml`, `ci_sync_scripts.yml`, `zts-packages`) | `uses: …@<commit-SHA> # vX.Y.Z` in `ig-publisher.yml` (`ci_build.yml`), `validation.yml` (both validation workflows), `sync-scripts.yml` (`ci_sync_scripts.yml`), `module-release.yml` and `go-publish.yml` (`zts-packages`). Bumped together by the Dependabot group `mii-kds-module-template`; keep all six pins on the same template release |
| Dev container (base-image digest, feature versions, SUSHI/Jekyll installs) | `.devcontainer/devcontainer.json` — a synced file: new pins arrive with a template release ([below](#files-synced-from-the-module-template)), never by editing it here. **Meant to be pin-for-pin identical (same image digest and tool pins; the `name` field and comments differ) to the dev container in [`ig-template-mii-kds`](https://github.com/medizininformatik-initiative/ig-template-mii-kds)** — the template package and the modules built from it must agree on the toolchain; nothing cross-checks them, and drifted pins mean a module builds in one environment and fails in the other |

Until a pin's file lands, the tracking issue shows a `pin not found` row — a
reminder, not an error. Two more rows do not compare versions for now:

- **`pin not found`** on `de.medizininformatikinitiative.template`: `ig.ini`
  references the template by repository URL, which is not a version pin, so
  the row cannot compare versions. Its *Latest* column comes from
  `packages.fhir.org` once the package is published there and from the
  template repo's GitHub releases until then; `not yet published` would appear
  only if neither source had a release. The row compares once `ig.ini` carries
  the published `id#version` pin.
- **`transitive — bump via the template pin`** on `fhir2.base.template`: this
  repo does not pin the base template; the IG template does. A newer base
  template therefore arrives with the template release that bumps it — while
  `ig.ini` follows the template's `main` by URL, with the first build after
  that release; once the package is published, by bumping the
  `de.medizininformatikinitiative.template` pin in `ig.ini`. The row exists so
  base2 releases stay visible.

## Honest coverage limits — read this before trusting a green scan

The layer-C scanners cover the **tooling** ecosystems only (npm, gem,
Docker/OS packages, GitHub Actions). They do **not** meaningfully cover:

- **FHIR content packages** (`de.medizininformatikinitiative.template`,
  `fhir2.base.template`, `de.basisprofil.r4`, MII Kerndatensatz packages, …)
  — not indexed in any vulnerability database.
- **The IG Publisher jar** — a downloaded binary, likewise not indexed.

For those artifacts the **layer-B version checker is the available safeguard**:
staying on the latest reviewed release is the only systematic mitigation.
A green Security tab therefore does *not* mean "the FHIR toolchain is known
to be safe" — it means "no known vulnerability in the scannable ecosystems".

Two further dev-container limits, stated plainly:

- The `trivy-image` job scans the **pinned base image**, not a fully built dev
  container: feature layers and the `postCreateCommand` installs (SUSHI,
  Jekyll) are not in the scanned image. Their manifests are covered by the
  fs/OSV scans and layer B.
- **Nothing auto-bumps the base-image digest.** A `trivy-image` finding against
  the base image is the signal to have the digest bumped in
  `mii-kds-module-template`; `devcontainer.json` is a synced file and gets the
  new digest with the next template release.

## Files synced from the module template

The template owns `scripts/` (except the files in
[`scripts/MODULE.md`](../scripts/MODULE.md)), `.github/dependabot.yml` (except
its `target-branch`) and `.devcontainer/`; the decision is ADR 0016 in
[`mii-kds-module-template`](https://github.com/medizininformatik-initiative/mii-kds-module-template/blob/main/docs/adr/0016-three-channels-from-template-to-module.md).
`sync-scripts.yml` keeps them equal to the latest template **release**:

- **Weekly and on dispatch** it opens a pull request `chore/sync-scripts-<sha>`
  against `dev` when a file differs. The schedule runs from `main`, so it starts
  once the workflow has reached `main` with a release. GitHub starts no checks
  on a pull request opened by the workflow: close and reopen it, then review and
  merge it.
- **On every pull request** it only compares, and fails when a synced file
  differs: after an edit here, or after a new template release until the sync
  pull request is merged.

Run it locally with `bash scripts/sync-scripts.sh` (`--check` only compares).
Dependabot reads its configuration from `main`. Until this version of
`dependabot.yml` is there, it can still propose dev container features; close
such a pull request, the sync check fails on it.

Never edit a synced file here. Fix it in the template, or put what only this
module needs into a file of its own and list it in `scripts/MODULE.md`.

## Ground rules

- **Never auto-merge, never auto-float.** Every bump is a PR/issue a human
  reviews (changelog first) and merges into `dev`.
- **Version and checksum move together.** An IG Publisher bump always includes
  the recomputed jar SHA-256 — never one without the other.
- Update PRs (Dependabot) target `dev`, never `main`. The version checker
  only opens a tracking issue — it never opens a PR.

## How-tos

- Review a proposed bump: [`docs/recipes/review-a-dependency-update.md`](recipes/review-a-dependency-update.md)
- Triage a Security-tab finding: [`docs/recipes/triage-a-vulnerability-alert.md`](recipes/triage-a-vulnerability-alert.md)
- Run the checker locally: `node scripts/check-updates.mjs` (Node 22, no npm
  install needed; exits 0 always — drift is in the output)
- Run its unit tests (offline): `node --test scripts/check-updates.test.mjs`

## Accepted risks

Findings assessed as not applicable (and dismissed in the Security tab) are
recorded here so the reasoning survives the alert.

| Date | Finding (CVE/GHSA + artifact) | Why accepted | Review by |
|---|---|---|---|
| _none yet_ | | | |

## Recorded limits and decisions

<!-- Moved here from docs/open-tasks.md when the task board moved to the
     issue tracker (2026-08-16). DECIDED records and observed-behavior claims,
     not open tasks. -->

### Verified by observation, not by specification

Both are load-bearing claims this repository makes. They match what the pinned
IG Publisher does today, but neither is documented by HL7, so a toolchain bump
should re-check them.

- **The conformance summary table's *Expectation* column is derived from the
  English keywords SHALL/SHOULD/MAY.** This is the reason the statement list is
  English-only.
  [HL7 ig-guidance](https://build.fhir.org/ig/FHIR/ig-guidance/conformance-statements.html)
  documents the `§…§` marker and the `§§§` table but names no Expectation
  column. To settle it, run one build with a German-marked statement and record
  what the table shows in this file.
- **A Translation extension on `^title` does not reach the artifacts index.** A translated `^description` renders on the artifact's own
  page; a translated `^title` renders nowhere, and `artifacts.html` keeps the
  artifact's own (German) text. Recorded where the mechanism is documented.

### Known limits of the guards

The guards are worth more than the drift they catch, so their reach is stated
rather than assumed.

- **No test checks the terminology secret names.** The password secret is
  `SU_TERMSERV_CLIENT_PASSWORD`; a workflow that reads the wrong name
  `SU_TERMSERV_CLIENT_CERT_PASSWORD` would not be caught.
- **`qc/custom.rules.yaml` is only as good as its `parse` glob.** The .NET job
  that reads it is configured upstream to pass regardless of findings, so a
  mis-scoped glob costs coverage silently, not a red check — read its log.
- **`scripts/module-language-check.sh` is curated, not exhaustive.** It checks
  the language settings in `sushi-config.yaml`, that git tracks no English
  translation folder, and that every German twin (pages, intro notes,
  menu) has an English source and the header naming it. Its prose patterns
  match line by line, so a claim split across a line break passes. If you add a
  phrasing, add the pattern; do not weaken the existing ones.
- **Three SHA-pinned support repositories are not watched by the dependency
  checker** (`HL7/fhir-ig-history-template`, `HL7/fhir-web-templates`,
  `medizininformatik-initiative/kerndatensatz-meta`). They are re-resolved by
  hand; the workflow comments say so rather than claiming automation that does
  not exist.
- **The IG statistics report's German prose is no longer this repository's task.**
  The tool that writes it (`scripts/ig-stats.py`) and the skill that owned it
  (`skills/ig-analyze`) moved to the organization's skill catalog as
  `fhir-ig-analysis` — see [`../skills/RETIRED.md`](../skills/RETIRED.md). This
  repository keeps no copy (the vendored copy left on 2026-08-28); the skill is
  installed from the catalog when needed and its content is maintained there.
  Items about that tool belong to the catalog now; track them there, not here.
- **Two pins in `validation.yml` are not watched by any layer.** The
  reusable-workflow inputs `SUSHI_VERSION` and `JAVA_VALIDATOR_VERSION` are
  written as `${{ vars.X || '<version>' }}`, which the checker's env parser
  cannot read. `scripts/toolchain-pins.test.mjs` at least holds the SUSHI
  fallback equal to the pins in `go-publish.yml` and `module-release.yml`; nothing compares
  `JAVA_VALIDATOR_VERSION` against upstream — re-check it whenever the
  pinned template SHA moves.

### Cross-repo consistency — decided, not pending

This repository and the module template share a number of documentation
filenames, because `docs/` was inherited from the template. **No shared page is
identical any more**: every page here has been rewritten for this module, and
`docs/` is not synced. A module must be self-contained — replacing its copy
of `glossary.md` or `maintenance.md` with a link back to the template would
break the moment the module develops independently, which is the whole point of
having taken a copy.
