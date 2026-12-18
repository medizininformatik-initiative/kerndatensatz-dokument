# `input/` — the IG source tree

This directory layout is imported from
[kerndatensatz-basis](https://github.com/medizininformatik-initiative/kerndatensatz-basis)
(`main`). The IG Publisher and SUSHI read from these fixed paths — do not
rename them.

| Directory | What belongs there | Consumed by |
|---|---|---|
| `data/` | `translations_de.json`, derived from the German `.po` catalogue by `scripts/po-to-data.mjs` — do not edit it by hand. | IG Publisher (Jekyll `site.data`) |
| `fsh/` | FHIR Shorthand sources (profiles, extensions, value sets, …) — see `fsh/README.md` for the per-subdirectory convention | SUSHI |
| `pagecontent/` | The IG's narrative pages as Markdown (`index.md`, `guidance.md`, …). Every page listed under `pages:` in `sushi-config.yaml` needs a file here. **English is the default content language** (EN-first, MII meta wiki Release 2027); the German mirror lives in `translations/de/pagecontent/`. | IG Publisher |
| `images/` | Images referenced by pages and intro notes (the diagrams as SVG). | IG Publisher |
| `images-source/` | Editable sources of the diagrams: PlantUML (`.puml`) and Graphviz (`.dot`). The build does not render them; the SVGs are rendered by hand into `images/` (see [add UML diagrams](../docs/recipes/add-uml-diagrams.md)). | maintainers |
| `includes/` | Reusable HTML/Markdown fragments and `menu.xml` (basis idiom: the menu is maintained here, not via the `menu:` property in `sushi-config.yaml`, so the language switcher works). | IG Publisher |
| `intro-notes/` | Per-artifact intro/notes Markdown files (`StructureDefinition-<id>-intro.md` / `...-notes.md`), wired via the `path-pages` parameter. | IG Publisher |
| `resources/` | Hand-authored resource JSON that is not generated from FSH: the expansion-parameters manifest (`Parameters-expansion-manifest.json`), referenced by `path-expansion-params` in `sushi-config.yaml`, and two build-terminology CodeSystem fragments — see `resources/README.md`. | IG Publisher |
| `translations/` | Translation supplements. This module is **English-default with a German translation** under `translations/de/` — see `translations/README.md`. | IG Publisher (i18n) |
| `ignoreWarnings.txt` | Reviewed-and-accepted QA messages, each with a justifying comment. | IG Publisher QA |

Notes:

- `input/predefined-resources/` (the `path-resource` parameter) is referenced
  in `sushi-config.yaml` but does not exist: the module has no predefined
  resources.
