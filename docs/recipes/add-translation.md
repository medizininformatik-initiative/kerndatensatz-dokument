# Recipe: extend the translations of your module IG (menu, footer, content, resources, page titles)

**Goal.** Add or extend a translation for any part of your module IG — the
navigation **menu**, the **footer / base UI chrome**, the **narrative content**,
the **conformance resources**, and the **page titles, breadcrumbs and table of
contents**.

**Prerequisites.**

- The language must be declared in `sushi-config.yaml`: listed under
  `i18n-lang`, **and** its source folder listed under the
  `translation-sources` parameter. `en` ships pre-declared:

  ```yaml
  parameters:
    i18n-default-lang: de
    i18n-lang:
      - en
    translation-sources:
      - input/translations/en
  ```

  A folder that is not in `translation-sources` is never read — no warning, no
  error, the translation simply does not appear.

The five layers are independent — translate only the ones you need.

**Language policy.** This module is **German-default with an English translation**
(DE-first: KDS-Governance v4.0 §4.4 has implementation guides written primarily
in German; decided on 2026-12-15): German is the default
rendering language (`i18n-default-lang: de`), English
the recommended second rendering (`i18n-lang: [en]`, sources under
`input/translations/en`). Everything below works the same for a further language
— replace `en` with that language code and add it to `i18n-lang` **and**
`translation-sources`. `scripts/language-model-check.sh` accepts
`i18n-lang: [en]` only, so a further language also extends its configuration
check (section 1) in the same commit.

> **Why translation is *additive*:** you never edit the German source to
> translate it. Each language gets its own file beside the source, and a part
> with no translation falls back to the German source. Nothing added here can
> break a build — at worst it is ignored.

---

## The five layers at a glance

Your IG's visible text comes from five places, each with its **own** mechanism:

| # | Layer | Example text | Where the translation goes | You maintain it? |
|---|---|---|---|---|
| 1 | **Narrative content** | your page prose | `input/translations/<lang>/pagecontent/<same-filename>.md` | **yes** |
| 2 | **Menu** | `Home`, `Guidance` | `input/translations/<lang>/includes/menu.xml` | **yes** |
| 3 | **Base UI chrome** (footer, buttons, boilerplate) | `Generated <date>`, `Table of Contents` | the UI-string catalogs of the base template, which the **IG template** pins | **no — inherited** |
| 4 | **Conformance resources** | a profile element's `definition` | `input/translations/<lang>/<ResourceType>-<id>.po` | **yes** |
| 5 | **Page titles, breadcrumbs, table of contents** | the page heading `Guidance`, the breadcrumb trail, the ToC entries | `input/translations/<lang>/ImplementationGuide-<ig-id>.po` | **yes — and the file must be renamed** |

> Layer 5 is the one that is easy to miss: without it a page whose *content* is
> fully English still shows a German title, a German breadcrumb trail and a
> German entry in the table of contents.

---

## Steps

### 1. Narrative content (pages)

Put the translated page under `pagecontent/` in the translation-source folder,
with the **same file name** as the German source page:

```text
input/pagecontent/index.md                     # German  — the source
input/translations/en/pagecontent/index.md     # English — renders on /en/
```

- Keep structure, headings and links 1:1 with the German source page.
- Give the English page the header
  `<!-- English translation of the German default page input/pagecontent/<same-filename>.md. -->`
  (an English intro note names `input/intro-notes/<file>` and keeps the comment
  off its first line: IG Publisher 3.x stops the `-go-publish` run on an intro
  note that starts with `<`, `FILE_MAY_BE_HTML`);
  `scripts/language-model-check.sh` fails without it.
- Translate prose, not identifiers: leave artifact links
  (`StructureDefinition-<id>.html`, …) and FHIR ids unchanged.
- A page with no English translation falls back to the German source on `/en/`,
  with a "no translation available" note. Translate the pages that matter most
  first.

> **The mistake to avoid:** a `<name>-en.md` sibling inside `input/pagecontent/`
> is **not** a translation — the toolchain renders it as a *separate page* and
> `/en/` keeps showing German. It must live under
> `input/translations/<lang>/pagecontent/`, mirroring the HL7 reference IG
> [`FHIR/multi-lang-test-ig`](https://github.com/FHIR/multi-lang-test-ig).

---

### 2. Menu

This module maintains its menu as **files**, one per language:

```text
input/includes/menu.xml                      # German  — the source menu
input/translations/en/includes/menu.xml      # English translation
```

When you add, rename or remove a page, update **both** files (and the `pages:`
tree in `sushi-config.yaml`). The English menu keeps the header
`<!-- English translation of the German default page input/includes/menu.xml. -->`;
`scripts/language-model-check.sh` fails without it.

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
pins, not from your module. The base ships German itself, so you get German and
English for free.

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

For each resource whose text you want in English, add one supplement named
exactly `<ResourceType>-<id>.po`:

```text
input/translations/en/StructureDefinition-example-patient.po
```

Format (`msgid` = the German source, `msgstr` = the English translation):

```po
#: StructureDefinition.element.Patient.birthDate/definition
msgid "Geburtsdatum der Patientin oder des Patienten"
msgstr "Date of birth of the patient"
```

- The `msgid` must match the generated German text **byte for byte** — copy it
  from `fsh-generated/resources/<Type>-<id>.json` after `sushi .` (quote style,
  umlauts and trailing punctuation included).
- The location (`#:`) must be the one the publisher looks for: for a
  StructureDefinition `StructureDefinition.element.<element id>/<field>`, for
  other resources the element's path, which repeats the name of a nested
  element (`CodeSystem.concept.concept.definition` for a concept one level
  down).
- The file name must match the **generated** `resourceType` + `id`, not the FSH
  name.

### What actually renders (checked on IG Publisher 2.3.x)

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
| ExampleScenario texts | **Only in the package** — the actor, process and instance tables the publisher renders stay in the source language; `process.step.operation.type` is not translated at all |
| Resource `title` | **No** — it stays in the source language (German) in every rendering |
| ValueSet texts | **No** — a supplement is silently ignored |
| `ImplementationGuide.title`, `.publisher` and every `definition.page.title` | **Yes** — but through the IG-level catalogue, which is its own layer (§5) |

> **Do not "simulate" the unsupported cases.** A `ValueSet-*.po` is ignored —
> worse than an error, because it gives a false sense of coverage.

---

### 5. Page titles, breadcrumbs and the table of contents (the IG-level catalogue)

Page titles do **not** come from the page files. They come from
`ImplementationGuide.definition.page.title`, which SUSHI generates from the
`pages:` tree in `sushi-config.yaml`. Translating them therefore needs one
catalogue for the ImplementationGuide resource itself:

```text
input/translations/en/ImplementationGuide-<your-ig-id>.po
```

This one file drives the page heading, the breadcrumb trail and the table of
contents on `/en/`. Without it, a page whose prose is fully English still renders
`Anleitung` as its title, `Startseite > Anleitung` as its breadcrumb and
`Anleitung` in the ToC.

#### ⚠️ Rename the shipped catalogue — a file name that carries a placeholder

*Inherited from the module template; the bootstrap of this module has done this
step.* The module template ships this catalogue with a placeholder in its file
name, `ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po`, in its own translation
folder. This module ships it as
`input/translations/en/ImplementationGuide-mii-ig-dokument.po`.

**The publisher matches the catalogue to its IG resource BY FILE NAME**
(`<resourceType>-<id>`), so when you replace `{{MODULE_SLUG}}` in the file
*contents* you must **also rename the file** to match your IG's `id` in
`sushi-config.yaml`:

```sh
# your sushi-config.yaml has:  id: mii-ig-person
# <translation folder> = the folder the catalogue ships in
git mv '<translation folder>/ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po' \
       '<translation folder>/ImplementationGuide-mii-ig-person.po'
```

> **Why this bites:** a catalogue whose name does not match an IG resource id is
> **silently ignored** — no warning, no QA error, a green build. The only symptom
> is that page titles, breadcrumbs and the ToC stay in the default language, which
> is easy to mistake for "the publisher cannot do this". Besides this catalogue, only the two
> ImplementationGuide intro pages (`ImplementationGuide-mii-ig-{{MODULE_SLUG}}.md`
> in `input/pagecontent/` and its English mirror) carry a placeholder in their
> file *name* — those fail the build loudly when unrenamed
> (the (completed) module bootstrap step 4 renames all three);
> every other placeholder in this repository lives in file *contents* only.

#### The `msgid` rule

Each `msgid` must be **the exact title string from the `pages:` tree** in
`sushi-config.yaml`, character for character:

```yaml
# sushi-config.yaml
pages:
  guidance.md:
    title: Anleitung
```

```po
#: ImplementationGuide.definition.page.title
msgid "Anleitung"
msgstr "Guidance"
```

- **Include the root "Table of Contents" page.** The publisher generates it and
  it is *not* in your `pages:` tree, but its title goes through the same
  catalogue — without `msgid "Table of Contents"` the breadcrumb root keeps the
  generated string on every English page. The publisher emits that root title in
  English even here, so this module's catalogue carries it as an identity unit
  (`msgstr "Table of Contents"`).
- `ImplementationGuide.title` and `ImplementationGuide.publisher` are translated
  by the same file (the `publisher` entry is what makes the footer's
  `IG © <year> <publisher>` line English).
- A `msgid` with no matching title is ignored; a title with no `msgid` falls
  back to German. Neither fails the build, so check the rendering.
- **When you add, rename or remove a page**, update the `pages:` tree, both
  `menu.xml` files **and** this catalogue in the same commit.

---

### 6. Build and check

```sh
sushi .
# then the IG Publisher (see first-build-in-devcontainer.md), or push the branch
# and let CI build the /de/ and /en/ preview.
```

1. `/de/` — menu in German; footer shows the copyright, `Package … basiert auf
   FHIR …` and `Erstellt <date>`.
2. `/en/` — menu in English; footer shows `Package … based on FHIR …` and
   `Generated <date>`.
3. A translated page renders in English on `/en/`; an untranslated one falls back
   to the German source.
4. A translated profile element `definition` or code-system `description` is
   English on that resource's own `/en/` page, German on `/de/`. The artifacts
   index keeps the default-language (German) title and description in **both**
   trees.
5. On `/en/`, page **titles**, the **breadcrumb** trail (including its
   "Table of Contents" root) and the **table of contents** are English. If they
   are German, the IG-level catalogue is not being read — nine times out of ten
   because it was never renamed (§5).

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
| A translated page does not appear on `/en/` | It is a `<name>-en.md` sibling, or the file name differs from the German source page | Move it to `input/translations/en/pagecontent/<same-filename>` (§1) |
| A resource supplement does nothing | `msgid` mismatch, a location (`#:`) other than the publisher's, wrong file name, or an untranslatable field | Copy the `msgid` from `fsh-generated/resources/…`; check the location and the table in §4 |
| **Page content is English but the title, breadcrumb and ToC entry stay German** | The IG-level catalogue was never renamed from `ImplementationGuide-mii-ig-{{MODULE_SLUG}}.po` to your IG id, so the publisher never matched it to the resource | Rename it to `ImplementationGuide-<your-ig-id>.po` (§5) |
| One page title is English, another is not | That page's title is missing from the catalogue, or its `msgid` does not match the `pages:` title character for character | Add/correct the `msgid` (§5) |
| The breadcrumb root is not translated on `/en/` | The catalogue has no `msgid "Table of Contents"` unit | Add that entry (§5) |
| A whole language folder is ignored | The folder is not listed under the `translation-sources` parameter | Add it (Prerequisites) |

---

## Adding a third language

1. Add the code to `i18n-lang` **and** a matching entry to `translation-sources`
   in `sushi-config.yaml`. `scripts/language-model-check.sh` accepts
   `i18n-lang: [en]` only, so extend its configuration check (section 1) in the
   same commit.
2. Create `input/translations/<lang>/` with `pagecontent/`, `includes/menu.xml`
   and any resource `.po` files.
3. Copy the IG-level catalogue to
   `input/translations/<lang>/ImplementationGuide-<your-ig-id>.po` and translate
   its `msgstr` lines (§5) — otherwise that language's page titles, breadcrumbs
   and table of contents stay German.
4. Ask the template repo to add the language (§3): its header, footer and
   language selector list the offered languages explicitly, and a language the
   pinned base template has no UI-string catalog for renders blank footer/base
   labels until the template adds one.

## Toolchain note

The behaviour described in §5 was checked against IG Publisher 2.3.0: the
publisher renders a `pages:`-tree page with its `ImplementationGuide.definition.
page.title`, and the IG-level `.po` catalogue is what localizes that field. This
is publisher behaviour rather than a documented FHIR rule, so re-check the English
rendering after a publisher bump. Do not work around a missing translation with
sibling `<name>-en.md` pages or menu tricks — both break the language model.
