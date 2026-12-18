# Multi-language support (English default, German translation)

This module produces a bilingual IG with **English as the default language
and German as the translation** (maintainer decision 2026-12-17), the same
model as
[kerndatensatz-basis](https://github.com/medizininformatik-initiative/kerndatensatz-basis).

The corresponding `sushi-config.yaml` parameters (already set):

```yaml
parameters:
  i18n-default-lang: en
  i18n-lang:
    - de
  translation-sources:
    - input/translations/de
```

## Directory structure

```
input/
└── translations/
    └── de/                          # German translation supplements
        ├── pagecontent/             # Translated narrative pages (same file
        │                            #   names as input/pagecontent/)
        ├── includes/                # Translated fragments (e.g. menu.xml)
        ├── intro-notes/             # Translated per-artifact intro/notes
        ├── ImplementationGuide-<ig-id>.po
        │                            # IG-level catalogue: page titles,
        │                            #   breadcrumbs, table of contents
        └── *.po                     # Resource translations (PO format), e.g.
                                     #   StructureDefinition-<id>.po (none yet)
```

## Workflow: adding German translations

1. **Build first.** The IG Publisher generates translation templates for
   every resource into `translations/<lang>/po/` — `translations/de/po/` for
   this module — at the repo root (gitignored) on each build.
2. **Resources (profiles, extensions, value sets, …):** the FHIR artifacts of
   this module are authored in German, so they need no German `.po`. English
   resource text cannot come from a `.po` (English is the default language);
   it takes a translation extension in the FSH (the `Translation`,
   `DescriptionIntl` and `CommentedDescriptionIntl` RuleSets in
   `input/fsh/common/rulesets.fsh`). For a resource authored in English, copy the generated
   `.po` file into `input/translations/de/`, translate the `msgstr` lines
   (Poedit, any text editor, or machine translation with human review), and
   rebuild. Only some resource types and fields actually render — see the
   renders/does-not-render table in
   [`docs/recipes/add-translation.md`](../../docs/recipes/add-translation.md)
   §4 before you invest in a supplement.
3. **Pages:** create the German page under
   `input/translations/de/pagecontent/<same-filename>.md`; the publisher
   matches it to the English source page in `input/pagecontent/` by file name.
4. **Menu:** maintain the translated `menu.xml` under
   `input/translations/de/includes/`.
5. **Page titles, breadcrumbs and the table of contents:** these come from the
   ImplementationGuide resource, not from the pages, so they need the IG-level
   catalogue `ImplementationGuide-<your-ig-id>.po`. This repository ships it as
   `ImplementationGuide-mii-ig-dokument.po`; the name matches the IG `id`
   (in the module template it carries a placeholder and has to be renamed, or
   the publisher never finds it and silently leaves those labels in English).
   Each `msgid` is the exact English page
   `title` from `sushi-config.yaml`, plus the generated root page
   `"Table of Contents"`. See
   [`docs/recipes/add-translation.md`](../../docs/recipes/add-translation.md) §5.

Translations placed under `input/translations/de/` are preserved across
rebuilds; everything under the repo-root `translations/` directory is
generated output.

Useful references:

- PO format: https://www.gnu.org/software/gettext/manual/html_node/PO-Files.html
- FHIR multi-language guidance: https://build.fhir.org/ig/FHIR/ig-guidance/languages.html

## Two rules for resource `.po` files (measured 2026-09-05)

The publisher injects every `.po` translation into the resource as a
`translation` extension before validating it, so the `.po` shapes the published
package, and two shapes break it:

- **Never leave a `msgstr` empty.** An empty translation still becomes an
  extension, with no `content` — the validator reports `ext-1` and a missing
  `content.value[x]` for each. Either translate the string or delete the entry.
- **Do not translate a string the FSH already translates.** A `.po` entry for
  a string that already carries a translation extension in the FSH is merged
  into that extension as an undefined `value` sub-extension.

## Translations in generated tables

The publisher applies the `.po` files when it renders artifact pages and fragments, but not to `package.db`, which the `{% sql %}` / `{% sqlToData %}` directives query — a generated table would show the resources' own text on the translated page. Translation extensions written in the FSH (the `Translation` and `DescriptionIntl` RuleSets) are part of the resource and therefore in `package.db`; a `{% sql %}` query can select them directly, as `input/pagecontent/logical-models.md` does for the English definitions of the logical model. For `.po` translations, `scripts/po-to-data.mjs` therefore derives `input/data/translations_<lang>.json` (one map `msgid → msgstr` per resource) from the `.po` files; Jekyll exposes it as `site.data.translations_<lang>`, and a page looks a string up like this:

```liquid
{{ site.data.translations_de['StructureDefinition-<id>'][row.Definition] | default: row.Definition }}
```

This module has only the IG-level catalogue, so `translations_de.json` holds
page titles only.

Run `node scripts/po-to-data.mjs` after every change to a `.po` file and commit the data file; `scripts/module-check.mjs` (M14) fails when the two drift. The `.po` stays the single source.
