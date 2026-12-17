# `scripts/`

Every executable helper in this repository. One directory, one concern: things
you run. The split between a `tools/` and a `scripts/` directory was not one a
reader could predict, so there is only this one.

The name matters: `go-publish.yml` checks this repository out into `automation/`
and calls `automation/scripts/...`, so the path is a contract with the
publication workflow. The same helper lives at the same path in
`ig-template-mii-kds`.

## Publication automation

Imported from
[kerndatensatz-basis](https://github.com/medizininformatik-initiative/kerndatensatz-basis)
(`main`). These support the gated formal-publication workflow
(`.github/workflows/go-publish.yml`), which runs their unit tests by an EXPLICIT
list — not a glob, because this directory now holds unrelated helpers too.

| Script | What it does |
| --- | --- |
| `copy-localized-table-backgrounds.sh` | Copies the per-language table background assets into the staged site |
| `fix-cloud-redirects.mjs` | Rewrites cloud redirects in the staged publication webroot |
| `fix-ig-registry-entry.mjs` | Produces the reviewable FHIR IG Registry patch |
| `fix-publication-history-links.mjs` | Repairs history links across published versions |
| `install-history-template.mjs` | Installs the HL7 history template into the webroot |
| `merge-publication-webroot.mjs` | Merges the new version into the existing publication webroot |
| `verify-preview-preservation.mjs` | Asserts no branch preview was destroyed by a publication |

## This template's own helpers

| Script | What it does | Run by |
| --- | --- | --- |
| `convention-check.mjs` | Asserts the MII metadata contract (id/canonical/name/packageId, pinned versions) and that OPTIONAL (0..1) menu pages are decided before a release (M9, `docs/optional-pages.md`) | `convention-check.yml` |
| `po-to-data.mjs` | Derives `input/data/translations_<lang>.json` from `input/translations/<lang>/*.po` so pages that generate tables with the publisher's `sql`/`sqlToData` directives can look up translated resource text in Liquid (`--check` = parity only; convention-check M14) | local, before committing translation changes |
| `language-model-check.sh` | Fails the build when something contradicts the German-default / English-translation language model: the language settings in `sushi-config.yaml`, a tracked file in a German translation folder, prose (both trees, single lines and adjacent pairs), or an English page, intro note or the English menu without its header | `convention-check.yml` |
| `check-updates.mjs` | Reports drift between the pinned toolchain and what upstream released | `dependency-check.yml` |
| `gen-rendering-demo.py` | Regenerates the demonstration page in both languages from `demo-en.md` / `demo-de.md` + `rendering-demo-codes.json` — run `python3 scripts/gen-rendering-demo.py .` after editing either source; never hand-edit the generated pages | a maintainer, after editing the demo sources |
| `set-su-termserv-secrets.sh` | Validates an SU-TermServ client certificate and uploads it as repository secrets | a maintainer, once |
| `seed-comparison-cache.sh` | Places the previous release's `package.tgz` (a GitHub Release asset) into `~/.fhir/packages` so the publisher's `version-comparison` can load it; skips versions on packages.fhir.org and is a no-op without an active parameter | the template's `ci_build.yml` (through `ig-publisher.yml`), `module-release.yml`, `go-publish.yml` (before the publisher) |
| `self-check-substitute.sh` | **Template repo only.** The single source of truth for the self-check placeholder values; substitutes them into workspace copies of `sushi-config.yaml`, `ig.ini` and `input/**` — contents *and* file names. With `SELF_CHECK_RELEASE_TAG=vX.Y.Z` the demo IG's CalVer is derived from the tag instead of the fixed draft value, and the value it wrote is reported as `demo_version` | `ig-publisher.yml` (preview), `release-demo.yml` (released demo) |
| `gen-pages-index.mjs` | **Template repo only.** Generates the `gh-pages` ROOT `index.html` — a plain autoindex-style listing of `branches/dev/` and the latest `demo/<tag>/` (only what exists in the checkout; older demos and other previews stay deployed but deliberately unlisted). Replaced `update-demo-links.mjs`, the conservative repointer of the retired hand-authored landing page | `release-demo.yml`, `ig-publisher.yml` (template repo only), and manually |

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
node --test scripts/*.template-test.mjs   # scaffold contract — template repo only
```

Three of these test the repository rather than a script:
`toolchain-pins.test.mjs` fails when the `env:` pin blocks of `go-publish.yml`
and `module-release.yml` stop agreeing (they must be copies — a workflow
cannot read another workflow's `env:`) or when `validation.yml`'s SUSHI
fallback differs from their `SUSHI_VERSION`. It skips `ig-publisher.yml`,
which calls the template's reusable `ci_build.yml`, so the preview pins are
not compared; `release-demo.yml` is tolerated as absent because the bootstrap
removes it from a module.
`publication-url-consistency.template-test.mjs` asserts the placeholder
metadata contract, and `intro-notes.test.mjs` fails when a file in
`input/intro-notes/` or `input/translations/<lang>/intro-notes/` starts with
`<`, such as a leading HTML comment: IG Publisher 3.x copies these files into
the output and stops the `-go-publish` run on them (`FILE_MAY_BE_HTML`).
