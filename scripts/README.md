# `scripts/`

Every executable helper in this repository. One directory, one concern: things
you run. The split between a `tools/` and a `scripts/` directory was not one a
reader could predict, so there is only this one.

The name matters: `go-publish.yml` checks this repository out into `automation/`
and calls `automation/scripts/...`, so the path is a contract with the
publication workflow.

## Publication automation

Imported from
[kerndatensatz-basis](https://github.com/medizininformatik-initiative/kerndatensatz-basis)
(`main`). These support the gated formal-publication workflow
(`.github/workflows/go-publish.yml`), which runs their unit tests by an EXPLICIT
list — not a glob, because this directory now holds unrelated helpers too.

| Script | What it does |
| --- | --- |
| `copy-localized-table-backgrounds.sh` | Copies the per-language table background assets into the release build and the staged site |
| `fix-cloud-redirects.mjs` | Rewrites cloud redirects in the staged publication webroot |
| `fix-ig-registry-entry.mjs` | Produces the reviewable FHIR IG Registry patch |
| `fix-publication-history-links.mjs` | Repairs history links across published versions |
| `install-history-template.mjs` | Installs the HL7 history template into a webroot. Helper for importing an existing publication history; no workflow step runs it, only its unit tests run |
| `merge-publication-webroot.mjs` | Replaces the site content with a published webroot and keeps the branch previews. Helper for the same import; no workflow step runs it, only its unit tests run |
| `verify-preview-preservation.mjs` | Asserts no branch preview was destroyed by a publication |

## Other helpers

| Script | What it does | Run by |
| --- | --- | --- |
| `convention-check.mjs` | Asserts the MII metadata contract (id/canonical/name/packageId, pinned versions) and that OPTIONAL (0..1) menu pages are decided before a release (M9, `docs/optional-pages.md`) | `convention-check.yml` |
| `po-to-data.mjs` | Derives `input/data/translations_<lang>.json` from `input/translations/<lang>/*.po` so pages that generate tables with the publisher's `sql`/`sqlToData` directives can look up translated resource text in Liquid (`--check` = parity only; convention-check M14) | local, before committing translation changes |
| `language-model-check.sh` | Fails the build when the language settings in `sushi-config.yaml`, a tracked file in an English translation folder, a German twin without its header, or prose contradict the English-default / German-translation language model | `convention-check.yml` |
| `check-updates.mjs` | Reports drift between the pinned toolchain and what upstream released | `dependency-check.yml` |
| `meta-pin-drift.mjs` | Warns when the module's direct pins of HL7 Terminology and the HL7 Extensions Pack differ from the versions the pinned Meta package ships | `dependency-check.yml` |
| `set-su-termserv-secrets.sh` | Validates an SU-TermServ client certificate and uploads it as repository secrets | a maintainer, once per certificate |
| `check-publication-package.mjs` | Rejects a `package.tgz` that is not the one `go-publish.yml` published (`file://` url, `notForPublication`, wrong id, version or canonical) | `publish-simplifier.yml`; a maintainer before attaching or uploading a package |
| `seed-comparison-cache.sh` | Places the previous release's `package.tgz` (a GitHub Release asset) into `~/.fhir/packages` so the publisher's `version-comparison` can load it; skips versions on packages.fhir.org and is a no-op without an active parameter | the template's `ci_build.yml` (through `ig-publisher.yml`), `module-release.yml`, `go-publish.yml` (before the publisher) |

## Moved out of this directory

`ig-stats.py` and `ig-translate.sh` were the tooling of the `ig-analyze` and `ig-translate` skills.
Both skills moved to the organization's skill catalog and took their scripts with them, so the
tooling now ships *inside* the skill instead of being reached by parent traversal out of
`skills/…` into here. They are `fhir-ig-analysis` and `fhir-ig-translation` in
[`agent-skills`](https://github.com/forschungsgruppe-digital-health/agent-skills); this repository
keeps no copies of them (the vendored copies left on 2026-08-28) — install from the catalog when
needed. See [`../skills/README.md`](../skills/README.md) and
[`../skills/RETIRED.md`](../skills/RETIRED.md). No workflow invoked either script.

## Tests

```bash
node --test scripts/*.test.mjs            # every unit test (what CI runs on a PR)
```

Two of these test the repository rather than a script:
`toolchain-pins.test.mjs` fails when the `env:` pin blocks of `go-publish.yml`
and `module-release.yml` stop agreeing (they must be copies — a workflow
cannot read another workflow's `env:`) or when `validation.yml`'s SUSHI
fallback differs from their `SUSHI_VERSION`. It skips `ig-publisher.yml`,
which calls the template's reusable `ci_build.yml`, so the preview pins are
not compared. `intro-notes.test.mjs` fails when a file in
`input/intro-notes/` or `input/translations/<lang>/intro-notes/` starts with
`<`, such as a leading HTML comment: IG Publisher 3.x copies these files into
the output and stops the `-go-publish` run on them (`FILE_MAY_BE_HTML`).
