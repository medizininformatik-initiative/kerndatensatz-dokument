# Scripts this module owns

Most files in this directory are **synced** from
[`mii-kds-module-template`](https://github.com/medizininformatik-initiative/mii-kds-module-template)
and described in [`README.md`](README.md), which is itself synced. Do not edit
them here: the next sync overwrites the change. Fix them in the template, or put
what only this module needs into a file of its own.
[`.template-sync`](.template-sync) records the template release the copies come
from; how the sync runs is in
[`docs/maintenance.md`](../docs/maintenance.md#files-synced-from-the-module-template).

The sync leaves these files alone:

| Script | What it does | Run by |
| --- | --- | --- |
| `module-check.mjs` | The checks this module adds to `convention-check.mjs`: `package.json` matches `sushi-config.yaml` (M12), no review marker reaches a release (M13), the translation data matches the `.po` files (M14) | `convention-check.yml` |
| `module-language-check.sh` | Guards the language model: the language settings in `sushi-config.yaml`, no tracked English translation folder, the header of every German twin, and prose that contradicts the model. **Replaces the synced `language-model-check.sh`**, which checks prose only and has no room for this module's reviewed exceptions; no workflow runs that one here | `convention-check.yml` |
| `check-publication-package.mjs` | Rejects a `package.tgz` that is not the one `go-publish.yml` published (`file://` url, `notForPublication`, wrong id, version or canonical) | `publish-simplifier.yml`; a maintainer before attaching or uploading a package |
| `po-to-data.mjs` | Derives `input/data/translations_<lang>.json` from `input/translations/<lang>/*.po`, so pages that build tables with the publisher's `sql`/`sqlToData` directives can look up translated text in Liquid (`--check` = compare only) | local, before committing translation changes |
| `intro-notes.test.mjs` | Fails when a file in `input/intro-notes/` or its translation starts with `<`: IG Publisher 3.x stops the `-go-publish` run on such a file (`FILE_MAY_BE_HTML`) | `convention-check.yml`, with all `*.test.mjs` |

Synced but without a use here: `sync-ig-template.sh` and
`resolve-ig-template-source.sh` (this repository has no vendored `ig-template/`).
