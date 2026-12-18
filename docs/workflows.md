# How this repository operates — CI, branches and releases

This page covers **every** file in `.github/workflows/` — eight workflows. If
you add one, add a row; a workflow that is not in the table below is
undocumented, and that is a defect.

## Branching

Same model as described in [CONTRIBUTING.md](../CONTRIBUTING.md): `main`
(stable, default) · `dev` (integration) · short-lived
`feat|fix|docs|chore|refactor/*` off `dev`; `dev → main` is a **merge commit**. Anything that lands on `main`
without going through `dev` has to be back-merged into `dev` before the next
`dev → main` merge.

---

## The workflows

| Workflow | Trigger | What it does | Output | Toggle (default) | Human-gated? |
| --- | --- | --- | --- | --- | --- |
| `ig-publisher.yml` | push to any branch except `main`/`gh-pages`/`fsh-generated`; `workflow_dispatch` | Thin caller of the template's reusable `ci_build.yml`, pinned by commit SHA: builds the IG (SUSHI + IG Publisher) and deploys a branch preview. The tool pins live in `ci_build.yml`. The publisher's own `version-comparison` (set to `2026.0.1`) needs a formal publication history at the canonical, which the MII website does not serve yet (see [release.md § 2](release.md#2-update-the-version--human)) | `gh-pages/branches/<branch>/` + PR comment | `ENABLE_PREVIEW` (ON) · `ENABLE_VERSION_COMPARISON` (ON) | no |
| `cleanup-gh-pages.yml` | schedule (Sun 00:00 UTC); `workflow_dispatch` (input `dry_run`: list stale previews without deleting) | Prunes previews of deleted branches; keeps root + version paths | pruned `gh-pages` | `ENABLE_PREVIEW` (ON) | no |
| `validation.yml` | push to `dev`/`main`; any pull request; `workflow_dispatch` | Runs the **MII reusable validation** workflows (`ci_dotnet_validation.yml`, `ci_java_validation.yml`) over `fsh-generated/resources` | validation report | `ENABLE_VALIDATION` (ON) | no |
| `convention-check.yml` | push/PR to `dev`/`main`/`release/**`; `workflow_dispatch` (input `strict`: force release mode) | The **single** convention checker: metadata-contract patterns (hard on release branches) + the optional-page decision gate (M9, `docs/optional-pages.md`) + this module's own checks (`scripts/module-check.mjs`, M12 to M14) + the language-model guard (`scripts/module-language-check.sh`) + the offline test suites (`scripts/*.test.mjs`); the advisory repo ↔ MII-wiki drift review is a manual review, not part of this workflow | check result | `ENABLE_CONVENTION_CHECK` (ON) | no |
| `module-release.yml` | push of a CalVer tag `vYYYY.n.n`; `release: published` (the announcement); `workflow_dispatch` (dry run) | Builds, creates the draft GitHub Release without a package (a prerelease when the version contains `-`), announces to the MII Zulip (topic *Releases*), hands off to `go-publish` | release | `ENABLE_MODULE_RELEASE` (ON) · `ENABLE_ZULIP_ANNOUNCE` (ON) | production publish is gated |
| `go-publish.yml` | `workflow_dispatch` **only** | Production `-go-publish` of the IG website; `publish:false` = full dry run by default, run on the release tag before the draft release is published; `publish:true` only from `main`, after the maintainer's approval in the `publication` environment | published IG | — | **always human-triggered** |
| `publish-simplifier.yml` | `workflow_dispatch` **only** (input `version`) | Uploads the `package.tgz` that `go-publish.yml` published on the IG website to Simplifier, after `scripts/check-publication-package.mjs` has accepted it. Needs the Simplifier secrets; for Release 2027 the TF KDS uploads instead (see [release.md § 9](release.md#9-distribute-the-package--human-simplifier-tf-kds-release-2027)) | package on Simplifier | — | **always human-triggered**, from `main`, approved in the `publication` environment |
| `dependency-check.yml` | schedule (Mon 06:00 UTC); `workflow_dispatch` | Version drift (IG Publisher, SUSHI, Jekyll, the IG template, FHIR deps) → one tracking issue | `dependencies` issue | `ENABLE_DEPENDENCY_CHECK` (ON) | proposals only |
| `security-scan.yml` | schedule (Mon 07:00 UTC); PR to `dev`; `workflow_dispatch` | OSV + Trivy (fs + dev-container image) | SARIF in Security tab | `ENABLE_SECURITY_SCAN` (ON) | no |
| `sync-scripts.yml` | schedule (Mon 05:30 UTC); `workflow_dispatch`; every PR (check only) | Thin caller of the template's `ci_sync_scripts.yml`: keeps the synced files (`scripts/`, `.github/dependabot.yml`, `.devcontainer/`) equal to the latest template release. Opens a PR against `dev` when they differ and fails a PR whose copies do (see [maintenance.md](maintenance.md#files-synced-from-the-module-template)) | sync PR | `ENABLE_SCRIPT_SYNC` (ON) · `ENABLE_DEPENDABOT_SYNC` (ON) · `ENABLE_DEVCONTAINER_SYNC` (ON) | never auto-merges |

Notes:
- **The reusable validation needs two files in the repo root**, at fixed paths the
  MII workflows read: `qc/custom.rules.yaml` (the Simplifier quality-control rule
  set — MII naming conventions) and `advisor.json` (the errors the HL7 Java
  validator may ignore). The .NET job is configured upstream to always pass, so a
  naming violation appears in its log, not as a red check.
- **Terminology** is auto-selected, not a toggle: builds use **SU-TermServ** when the
  client-cert secrets are present, else fall back to a public server with a
  notice: `module-release.yml` and `go-publish.yml` to the server of HL7
  Deutschland (`tx.fhir.de`), the preview build (the template's `ci_build.yml`)
  to `tx.fhir.org`.
  The reusable Java validation has no such fallback (see [secrets.md](secrets.md)).
- **Pages mode** (`vars.PAGES_ACTIONS_ENABLED`) chooses the gh-pages push vs the
  Actions deploy path; either serves the previews. Set it to match Settings →
  Pages ("Deploy from a branch → `gh-pages`" ⇒ leave it unset; "GitHub Actions"
  ⇒ set it to `true`); a mismatch is what makes a preview URL 404. Only
  `go-publish.yml` with `publish: true` *requires* the value `true` — it hard-fails
  without it. On the Actions path the deploy job runs in the `github-pages`
  environment, and that environment's deployment-branch rules (Settings →
  Environments → `github-pages`) decide which branches may deploy a preview. A
  branch outside them still builds, but "Deploy GitHub Pages (Actions mode)"
  fails with "not allowed to deploy to github-pages due to environment
  protection rules". The working-branch prefixes in
  [`CONTRIBUTING.md`](../CONTRIBUTING.md) are the ones the rules allow;
  Dependabot's `dependabot/**` branches are not among them.
- **Dependabot** is switched by its config presence, not an `if:`.
- A few steps in the template's `ci_build.yml`, which `ig-publisher.yml` calls,
  run only when the calling repository is `mii-kds-module-template`
  (self-substitution, comparison demo, Pages root index). They never run here.

### The toggle summary

The full inventory — every repository variable the workflows read. All of them
default correctly when unset, except the two ZTS variables at the end: since
Base 2027.0.0 this module needs `ZTS_PACKAGES` set, and both package names
accepted in `ZTS_ACCEPTED_DOWNLOAD_CONDITIONS` (at organisation or repository
level); [secrets.md](secrets.md) covers the *secrets* that enable the gated
features.

| Pipeline | Variable | Default |
| --- | --- | --- |
| IG build + preview | `ENABLE_PREVIEW` | ON |
| Preview deploy path | `PAGES_ACTIONS_ENABLED` | unset (gh-pages push mode) |
| Reusable validation | `ENABLE_VALIDATION` | ON |
| Convention check | `ENABLE_CONVENTION_CHECK` | ON |
| Dependency check | `ENABLE_DEPENDENCY_CHECK` | ON |
| Security scan | `ENABLE_SECURITY_SCAN` | ON |
| Publisher version comparison | `ENABLE_VERSION_COMPARISON` | ON (when set to `false`, the build comments out `version-comparison` in `sushi-config.yaml` and sets the publisher's `n/a`; this module sets `version-comparison: "2026.0.1"`) |
| Sync of the template files | `ENABLE_SCRIPT_SYNC`; `ENABLE_DEPENDABOT_SYNC` and `ENABLE_DEVCONTAINER_SYNC` leave out their files | ON |
| Module release (CalVer) | `ENABLE_MODULE_RELEASE` | ON |
| MII Zulip announcement | `ENABLE_ZULIP_ANNOUNCE` | ON |
| Production `-go-publish` | manual `workflow_dispatch` + `publish:false` | OFF (gated) |
| BfArM ZTS download conditions | `ZTS_ACCEPTED_DOWNLOAD_CONDITIONS` | organisation value (see [below](#fhir-packages-from-the-bfarm-zts)) |
| ZTS-only packages needed transitively | `ZTS_PACKAGES` | unset (see [below](#fhir-packages-from-the-bfarm-zts)) |

The release announcement is governed by `ZULIP_API_KEY` and
`ENABLE_ZULIP_ANNOUNCE` alone. `SUSHI_VERSION`, `JAVA_VALIDATOR_VERSION` and
`JAVA_VALIDATION_OPTIONS` are plain variables, not toggles — they override the
values `validation.yml` passes to the MII reusable workflows, and unset means
the pinned fallbacks written there
(see [maintenance.md](maintenance.md#where-each-pin-lives-single-source-of-truth)).

### FHIR packages from the BfArM ZTS

Base 2027.0.0 (`de.medizininformatikinitiative.kerndatensatz.base`) depends on
two packages that are published only on the BfArM Zentraler
Terminologieserver (ZTS, <https://terminologien.bfarm.de>), not on any package
registry: `kbv.all.terminology.allergyintolerance` 1.0.0 and
`bfarm.terminologien.icdo3` 2019.0.0. This module needs them only
transitively, but the IG Publisher and the HL7 Java validator load the
dependencies of every dependency and stop on a package they cannot resolve.
SUSHI loads only the direct dependencies and does not need them.

The template's action `.github/actions/zts-packages` (pinned by commit SHA)
installs them into the FHIR package cache before SUSHI runs. The preview build
(the template's `ci_build.yml`), `module-release.yml` and `go-publish.yml` call
it; `validation.yml` passes the same two variables to the reusable validation
workflows as the inputs `ZTS_ACCEPTED_DOWNLOAD_CONDITIONS` and `ZTS_PACKAGES`.

| Variable | Value for this module |
| --- | --- |
| `ZTS_ACCEPTED_DOWNLOAD_CONDITIONS` | Must list both names: `kbv.all.terminology.allergyintolerance,bfarm.terminologien.icdo3`. Every entry accepts the BfArM download conditions on behalf of the organisation and needs a recorded TF KDS decision first (template ADR 0013). As of 2026-12 the organisation variable lists only the KBV package; extending it is the preferred way. A repository variable of the same name **replaces** the organisation value, so it has to repeat every name. A ZTS-only candidate that is not listed fails the step with an error naming the package. |
| `ZTS_PACKAGES` | `kbv.all.terminology.allergyintolerance#1.0.0,bfarm.terminologien.icdo3#2019.0.0`. The action reads only the direct dependencies in `sushi-config.yaml`, so transitive packages have to be named here. These versions are a pin outside the repository: when a Base bump changes Base's ZTS-only dependencies, update the variable in step with the pin. |

Set `ZTS_ACCEPTED_DOWNLOAD_CONDITIONS` before `ZTS_PACKAGES`: a listed package
whose conditions are not accepted fails every build. No secret is involved.
The BfArM conditions forbid redistributing the package contents: **never
upload or cache `~/.fhir/packages`**, and never commit the packages. Every run
fetches them from the ZTS again, so a ZTS outage stops the preview, the
validation and the release build. For a local build, see
[recipes/first-build-in-devcontainer.md](recipes/first-build-in-devcontainer.md#common-errors--fixes).

**Accepted exception in the validation path:** the template's reusable
validation workflows at v1.0.2 (pinned in `validation.yml`; unchanged since
v1.0.0) run `Gefyra/fhir-pkg-tool` after the ZTS step with its Actions cache
on (its default), so they save `~/.fhir/packages` — the ZTS packages included — to this
repository's Actions cache. By maintainer decision (2026-12-16) this module
accepts that, as Base and Meta do. When a template release changes the
behaviour, re-pin `validation.yml` to it and drop this paragraph.

---

## Release — CalVer only

This module is released with **CalVer** `YYYY.n.n` via the MII Module Release
Workflow — see [release.md](release.md) and
[recipes/cut-a-release.md](recipes/cut-a-release.md). There is no SemVer
automation in this repository, and none may be added.

For Release 2027 the Meta wiki's transition rule applies: the TF KDS uploads
the package to Simplifier centrally, and `go-publish.yml` still publishes the
IG website and with it the only package that may be distributed; the `ig-registry.patch` it exports is not submitted — see
[release.md](release.md#release-2027-the-transition-rule).

---

## Secrets & enabling the gated features

The module builds and previews without secrets. To enable the optional gated
features — SU-TermServ terminology (for both the build and the reusable
validation) and the Zulip release announcement — see
[docs/secrets.md](secrets.md) for the exact `gh secret set` commands (including
why one secret name suffices: `validation.yml` maps `SU_TERMSERV_CLIENT_*` onto
the reusable workflow's `CDS_DEV_CLIENT_*` inputs at the call site). The
workflows are already wired.
