# Recipe: extend the translations of your module IG (menu, footer, content, resources, page titles)

**Goal.** Add or extend a translation for any part of your module IG — the
navigation **menu**, the **footer / base UI chrome**, the **narrative content**,
the **conformance resources**, and the **page titles, breadcrumbs and table of
contents**.

**Prerequisites.**

- The language must be declared in `sushi-config.yaml`: listed under
  `i18n-lang`, **and** its source folder listed under the
  `translation-sources` parameter. `de` ships pre-declared:

  ```yaml
  parameters:
    i18n-default-lang: en
    i18n-lang:
      - de
    translation-sources:
      - input/translations/de
  ```

  A folder that is not in `translation-sources` is never read — no warning, no
  error, the translation simply does not appear.

The five layers are independent — translate only the ones you need.

**Language policy.** This module is **English-default with a German translation**
(matching the sibling KDS modules): English is the default rendering language
(`i18n-default-lang: en`), German the second rendering (`i18n-lang: [de]`,
sources under `input/translations/de`). The module was DE-first for
`2027.0.0-rc.1` only (KDS-Governance v4.0 §4.4, decided on 2026-12-15) and was
switched back to EN-first on 2026-12-17. Everything below works the same for a
further language — replace `de` with that language code, add it to
`i18n-lang` **and** `translation-sources`, and extend the structural checks in
`scripts/module-language-check.sh`, which accept only `de`.

> **Why translation is *additive*:** you never edit the English source to
> translate it. Each language gets its own file beside the source, and a part
> with no translation falls back to the English source. Nothing added here can
> break a build — at worst it is ignored.

---

## The five layers at a glance

Your IG's visible text comes from five places, each with its **own** mechanism:

| # | Layer | Example text | Where the translation goes | You maintain it? |
|---|---|---|---|---|
| 1 | **Narrative content** | your page prose | `input/translations/<lang>/pagecontent/<same-filename>.md` (intro notes: `…/intro-notes/`) | **yes** |
| 2 | **Menu** | `Home`, `Guidance` | `input/translations/<lang>/includes/menu.xml` | **yes** |
| 3 | **Base UI chrome** (footer, buttons, boilerplate) | `Generated <date>`, `Table of Contents` | the UI-string catalogs of the base template, which the **IG template** pins | **no — inherited** |
| 4 | **Conformance resources** | a profile element's `definition` | authored in German in the FSH; English through FSH translation extensions | **yes — in the FSH, not in a `.po`** |
| 5 | **Page titles, breadcrumbs, table of contents** | the page heading `Guidance`, the breadcrumb trail, the ToC entries | `input/translations/<lang>/ImplementationGuide-<ig-id>.po` | **yes** |

> Layer 5 is the one that is easy to miss: without it a page whose *content* is
> fully German still shows an English title, an English breadcrumb trail and an
> English entry in the table of contents on `/de/`.

---

## Steps

### 1. Narrative content (pages)

Put the translated page under `pagecontent/` in the translation-source folder,
with the **same file name** as the English source page:

```text
input/pagecontent/index.md                     # English — the source
input/translations/de/pagecontent/index.md     # German  — renders on /de/
```

Intro notes work the same way: `input/intro-notes/<file>` is the English
source, `input/translations/de/intro-notes/<file>` its German twin.

- Keep structure, headings and links 1:1 with the English source page, and
  change the German twin in the same commit as its source.
- Keep the comment header the existing twins carry, which names the English
  source file; `scripts/module-language-check.sh` fails on a twin without it.
  In an intro note the comment must not be on the first line:
  IG Publisher 3.x stops the `-go-publish` run on an intro note that starts
  with `<` (`FILE_MAY_BE_HTML`).
- Translate prose, not identifiers: leave artifact links
  (`StructureDefinition-<id>.html`, …) and FHIR ids unchanged.
- A page with no German twin falls back to the English source on `/de/`,
  with a "no translation available" note. Translate the pages that matter most
  first.

> **The mistake to avoid:** a `<name>-de.md` sibling inside `input/pagecontent/`
> is **not** a translation — the toolchain renders it as a *separate page* and
> `/de/` keeps showing English. It must live under
> `input/translations/<lang>/pagecontent/`, mirroring the HL7 reference IG
> [`FHIR/multi-lang-test-ig`](https://github.com/FHIR/multi-lang-test-ig).

---

### 2. Menu

This module maintains its menu as **files**, one per language:

```text
input/includes/menu.xml                      # English — the source menu
input/translations/de/includes/menu.xml      # German translation
```

When you add, rename or remove a page, update **both** files (and the `pages:`
tree in `sushi-config.yaml`).

Rules:

- **Never add a `menu:` property to `sushi-config.yaml`.** SUSHI would generate a
  single `menu.xml` that cannot be translated and competes with these files —
  the navigation would then stay in one language on every rendering.
- Keep the `href` targets **identical** across languages; translate only labels.
- A dropdown parent must link to a **real page** (`href="#"` fails the
  template's menu QA check).
- Only **one** sub-menu level is supported.

---

### 3. Base UI chrome (footer, buttons, boilerplate) — inherited

The footer's `Links` / table-of-contents / QA-report labels, the copyright line,
`Package … based on FHIR …`, `Generated <date>` and the page-navigation buttons
come from the base template `fhir2.base.template`, which the **IG template**
pins, not from your module. The base ships German itself, so you get English and
German for free.

**Nothing to do here.** If a base label is blank in some language, the
fix belongs in the template repository
([`ig-template-mii-kds`](https://github.com/medizininformatik-initiative/ig-template-mii-kds)),
which pins the base template and lists the offered languages — see its
`docs/recipes/add-translation.md` §1. Open an issue there rather than patching
around it here.

> **Keep the template current** so you receive such fixes: with the
> repository-URL reference in `ig.ini` every build fetches the template's
> released `main` automatically — there is no vendored copy here that could go
> stale.

---

### 4. Conformance resources (profiles, code systems, questionnaires)

The FHIR artifacts of this module are **authored in German** — title,
description and element texts. Their English text comes **only from FSH
translation extensions**, written with the RuleSets in
`input/fsh/common/rulesets.fsh`:

```fsh
* insert Description({path}.attachment, Zugang zum Dokument, Zugang zum Dokument.)
* insert DescriptionIntl({path}.attachment, en, Access to the document, Access to the document)
```

- `Translation(path, language, translation)` adds one
  `http://hl7.org/fhir/StructureDefinition/translation` extension to any
  string (`^short`, `^definition`, `^comment`, an invariant's `human`, …).
- `DescriptionIntl` and `CommentedDescriptionIntl` add the English `short` /
  `definition` (/ `comment`) beside their German counterparts `Description` and
  `CommentedDescription`. Change both lines together.

**There are no resource `.po` files, and none can help.** A supplement under
`input/translations/de/` translates *into German*: its `msgid` is matched
against the text in the resource, its `msgstr` renders on `/de/`. It cannot
supply the English text, because the resource text is German already.

The table below records how the publisher applies a resource `.po` supplement —
relevant only if a resource is ever authored in English, so that a
`<ResourceType>-<id>.po` under `input/translations/de/` would translate it into
German. Such a file needs the `msgid` byte for byte as generated in
`fsh-generated/resources/<Type>-<id>.json`, the location (`#:`) the publisher
looks for (`StructureDefinition.element.<element id>/<field>`; for other
resources the element path, which repeats a nested element's name, e.g.
`CodeSystem.concept.concept.definition`), and the **generated**
`resourceType` + `id` as file name. Adding one also changes
`input/data/translations_de.json` (§5, M14).

#### What a `.po` supplement translates (checked on IG Publisher 2.3.x)

Checked on IG Publisher 2.3.0; the rows on StructureDefinitions, code systems
and ExampleScenarios also with IG Publisher 2.3.2 on a German-first preview
build from the migration of this module (branch
`fix/examplescenario-instances`, 2026-09-11, gh-pages commit `2e645955f`) and
in the publisher's import code. The workflows build with IG Publisher 3.0.11
since PR #104; the table is not re-checked against it yet.

| Field | Translated by a `.po` supplement? |
|---|---|
| A StructureDefinition's element `short` / `definition` / `comment` / `requirements` | **Yes** |
| A CodeSystem's (or Questionnaire's) resource-level `description` | **Yes** |
| `CodeSystem.concept.definition` | **Yes** — mind the location of a nested concept (see above) |
| `CodeSystem.concept.display` | **No** — localize with a language-tagged `designation` in the resource; a `.po` unit for the display overwrites that designation |
| A StructureDefinition's resource-level `description`, its invariant texts and its slicing descriptions | **No** — the publisher's StructureDefinition import does not read them; they need a translation extension in the FSH |
| ExampleScenario texts | **Only in the package** — the actor, process and instance tables the publisher renders stay in the authored language; `process.step.operation.type` is not translated at all |
| Resource `title` | **No** — it stays in the authored language in every rendering |
| ValueSet texts | **No** — a supplement is silently ignored |
| `ImplementationGuide.title`, `.publisher` and every `definition.page.title` | **Yes** — but through the IG-level catalogue, which is its own layer (§5) |

> **Do not "simulate" the unsupported cases.** A `ValueSet-*.po` is ignored —
> worse than an error, because it gives a false sense of coverage.

---

### 5. Page titles, breadcrumbs and the table of contents (the IG-level catalogue)

Page titles do **not** come from the page files. They come from
`ImplementationGuide.definition.page.title`, which SUSHI generates from the
`pages:` tree in `sushi-config.yaml` (English titles). Translating them
therefore needs one catalogue for the ImplementationGuide resource itself:

```text
input/translations/de/ImplementationGuide-mii-ig-dokument.po
```

This one file drives the page heading, the breadcrumb trail and the table of
contents on `/de/`. Without it, a page whose prose is fully German still renders
`Guidance` as its title, `Home > Guidance` as its breadcrumb and `Guidance` in
the ToC.

`input/data/translations_de.json` is derived from this catalogue by
`scripts/po-to-data.mjs`. After every change to the `.po`, run
`node scripts/po-to-data.mjs` and commit both files; `scripts/module-check.mjs` (M14)
fails on a stale data file.

#### ⚠️ Rename the shipped catalogue — a file name that carries a placeholder

*Inherited from the module template; the bootstrap of this module has done this
step.* The module template ships this catalogue with a placeholder in its file
name, `ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po`. This module ships it as
`input/translations/de/ImplementationGuide-mii-ig-dokument.po`.

**The publisher matches the catalogue to its IG resource BY FILE NAME**
(`<resourceType>-<id>`), so when you replace `{{MODULE_SLUG}}` in the file
*contents* you must **also rename the file** to match your IG's `id` in
`sushi-config.yaml`:

```sh
# your sushi-config.yaml has:  id: mii-ig-person
git mv 'input/translations/de/ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po' \
       'input/translations/de/ImplementationGuide-mii-ig-person.po'
```

> **Why this bites:** a catalogue whose name does not match an IG resource id is
> **silently ignored** — no warning, no QA error, a green build. The only symptom
> is that page titles, breadcrumbs and the ToC stay in the default language, which
> is easy to mistake for "the publisher cannot do this". Besides this catalogue,
> only the two ImplementationGuide intro pages
> (`ImplementationGuide-mii-ig-{{MODULE_SLUG}}.md` in `input/pagecontent/` and
> its translation twin) carry a placeholder in their file *name* — those fail
> the build loudly when unrenamed (the completed module bootstrap step 4
> renames all three); every other placeholder lives in file *contents* only.

#### The `msgid` rule

Each `msgid` must be **the exact English title string from the `pages:` tree**
in `sushi-config.yaml`, character for character; the `msgstr` is the German
title:

```yaml
# sushi-config.yaml
pages:
  guidance.md:
    title: Guidance
```

```po
#: ImplementationGuide.definition.page.title
msgid "Guidance"
msgstr "Anleitung"
```

- **Include the root "Table of Contents" page.** The publisher generates it and
  it is *not* in your `pages:` tree, but its title goes through the same
  catalogue (`msgid "Table of Contents"`). The publisher emits that root title
  in English, and this module's catalogue currently carries it as an identity
  unit (`msgstr "Table of Contents"`).
- `ImplementationGuide.title` and `ImplementationGuide.publisher` can be
  translated by the same file (the `publisher` entry drives the footer's
  `IG © <year> <publisher>` line). This module's catalogue carries page-title
  units only.
- A `msgid` with no matching title is ignored; a title with no `msgid` falls
  back to English. Neither fails the build, so check the rendering.
- **When you add, rename or remove a page**, update the `pages:` tree, both
  `menu.xml` files, this catalogue **and** `input/data/translations_de.json` in
  the same commit.

---

### 6. Build and check

```sh
sushi .
# then the IG Publisher (see first-build-in-devcontainer.md), or push the branch
# and let CI build the /en/ and /de/ preview.
```

1. `/en/` — menu in English; footer shows `Package … based on FHIR …` and
   `Generated <date>`.
2. `/de/` — menu in German; footer shows the copyright, `Package … basiert auf
   FHIR …` and `Erstellt <date>`.
3. A translated page renders in German on `/de/`; an untranslated one falls back
   to the English source.
4. A profile element's `short` / `definition` is German on that resource's own
   `/de/` page and English (from the translation extension) on `/en/`. Resource
   titles stay as authored in both trees.
5. On `/de/`, page **titles**, the **breadcrumb** trail and the **table of
   contents** are German. If they are English, the IG-level catalogue is not
   being read — nine times out of ten because it was never renamed (§5).
6. An address without a language folder redirects by the browser language and
   falls back to `/en/`.

The build must stay green (QA errors = 0).

---

## Expected result

Both renderings are complete: `/en/` and `/de/` each show their own menu, pages
and resource text, the footer labels are filled in, and the language switcher
moves between them.

## Common errors & fixes

| Symptom | Cause | Fix |
|---|---|---|
| Menu stays in one language everywhere | A `menu:` property crept into `sushi-config.yaml`, or the per-language menu file is missing | Remove the property; add `input/translations/<lang>/includes/menu.xml` (§2) |
| Menu QA error about `href="#"` | A dropdown parent has no real target | Point it at a real page (§2) |
| Navigation differs between languages | An entry was added to one menu file only | Keep both menu files in step (§2) |
| Base/footer labels blank in some language | Neither the pinned base template nor the IG template has a UI-string catalog for that language | Fix in the template repo (§3); rebuild once released — the URL reference in `ig.ini` fetches it |
| A translated page does not appear on `/de/` | It is a `<name>-de.md` sibling, or the file name differs from the English source page | Move it to `input/translations/de/pagecontent/<same-filename>` (§1) |
| A resource text is German on `/en/` | The element has no English translation extension | Add `DescriptionIntl` / `CommentedDescriptionIntl` / `Translation` in the FSH (§4) — not a `.po` |
| **Page content is German but the title, breadcrumb and ToC entry stay English** | The IG-level catalogue does not match the IG id (never renamed from `ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po`), so the publisher never matched it to the resource | Rename it to `ImplementationGuide-<your-ig-id>.po` (§5) |
| One page title is German, another is not | That page's title is missing from the catalogue, or its `msgid` does not match the English `pages:` title character for character | Add/correct the `msgid` (§5) |
| `scripts/module-check.mjs` (M14) fails | `input/data/translations_de.json` is out of step with the `.po` | Run `node scripts/po-to-data.mjs` and commit `input/data/` (§5) |
| A whole language folder is ignored | The folder is not listed under the `translation-sources` parameter | Add it (Prerequisites) |

---

## Adding a third language

1. Add the code to `i18n-lang` **and** a matching entry to `translation-sources`
   in `sushi-config.yaml`, and extend the structural checks in
   `scripts/module-language-check.sh` (and its tests) to accept them, in the
   same commit.
2. Create `input/translations/<lang>/` with `pagecontent/`, `intro-notes/` and
   `includes/menu.xml`.
3. Copy the IG-level catalogue to
   `input/translations/<lang>/ImplementationGuide-<your-ig-id>.po`, translate
   its `msgstr` lines (§5) and rerun `node scripts/po-to-data.mjs` — otherwise
   that language's page titles, breadcrumbs and table of contents stay English.
4. Add translation extensions for that language in the FSH (§4).
5. Ask the template repo to add the language (§3): its header, footer and
   language selector list the offered languages explicitly, and a language the
   pinned base template has no UI-string catalog for renders blank footer/base
   labels until the template adds one.

## Toolchain note

The behaviour described in §5 was checked against IG Publisher 2.3.0: the
publisher renders a `pages:`-tree page with its `ImplementationGuide.definition.
page.title`, and the IG-level `.po` catalogue is what localizes that field. This
is publisher behaviour rather than a documented FHIR rule, so re-check the German
rendering after a publisher bump. Do not work around a missing translation with
sibling `<name>-de.md` pages or menu tricks — both break the language model.
