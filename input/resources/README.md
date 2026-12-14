# `input/resources/` — hand-authored resources

<!-- Ported from kerndatensatz-basis (main): input/resources/ (the module's
     expansion-parameters manifest) and the MII meta wiki page
     "Terminology Version Policy". -->

Conformance resources that are **not** generated from FSH live here as JSON. The
IG Publisher loads every `.json`/`.xml` file in this directory into the IG (SUSHI
ignores it — SUSHI only reads `input/fsh/`).

## What is here

### `Parameters-expansion-manifest.json` — the terminology manifest

This is the module's **expansion-parameters manifest**: it pins the exact code
system versions that every ValueSet in this IG is expanded against, so that an
expansion produces the same codes today, at release time, and three years later
when a downstream project re-validates data against the published package.

MII policy — meta wiki, [*Terminology Version
Policy*](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy):
each MII CalVer release is bound to one fixed SNOMED CT version, listed per
CalVer line in the wiki table.

The shipped file pins the **SNOMED CT German Edition `20261115`**
(`http://snomed.info/sct/11000274103/version/20261115`) for this module's 2027
line, starting with the release after `2027.0.0-ballot.2` (which still pins the
International Edition `20260701`); the switch from the
International Edition is tracked in
[#70](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/70).
The wiki table still lists the International Edition `20260701` for the 2027
line; this module deviates from it deliberately until the table is updated
([#97](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/97)).
When your module moves to a later CalVer line, look the version up in the wiki
table and update **both** pin sites:

- this file (`Parameters-expansion-manifest.json`), and
- the six `$SCT|…/version/<yyyymmdd>` includes in
  `input/fsh/terminology/mii-vs-dokument-{sct-dokument-typ,sct-dokument-kategorie,einrichtungsart,fachgebiet}.fsh`
  — the ValueSets inline the versioned system, they do **not** go through the
  `$sct` alias in `input/fsh/aliases.fsh` (that alias is currently unused, so
  bumping it alone changes nothing).

Do not guess a version — if the wiki has no row for your CalVer line yet, ask the
MII Taskforce Core Data Set / the Interoperability Working Group before releasing.

The second pin, `artifact-version-policy-codes|3.0.0`, is the code system behind
the CRMI version-policy extension that `sushi-config.yaml` puts on the
ImplementationGuide resource (the RuleSets in `input/fsh/rulesets/crmi.fsh` are
provided but not yet applied to the individual artifacts; basis pins the code
system the same way). Add a `system-version` entry for every
further code system your module's value sets expand against — e.g. basis also
pins `http://hl7.org/fhir/encounter-status|4.0.1` because its Encounter profile
binds to it.

The file claims the CRMI profile with its version,
`crmi-manifestparameters|3.0.0-ballot`. The released Meta and Base packages
still bring CRMI 2.0.0 into the dependency tree, and the unversioned URL matched
both versions (QA warning "multiple different potential matches"). When the
`hl7.fhir.uv.crmi` pin in `sushi-config.yaml` moves, move this version with it.

The policy governs **ValueSet expansion**. MII profiles do not currently require
`Coding.version` for SNOMED CT in instance data (they do for ICD-10-GM, OPS and
ATC).

### How it is wired

Three places in `sushi-config.yaml` reference this file — all three are active:

| Where | What it does |
|---|---|
| `extension:` → `cqf-expansionParameters` | the IG resource points at the manifest (`Parameters/mii-param-<slug>-manifest`) |
| `parameters:` → `path-expansion-params` | tells the IG Publisher which file to read the pins from |
| `parameters:` → `pin-manifest` | names the manifest whose pins are written into the built package |

### When you create a module

1. **Replace `dokument` inside the file** — it appears in the resource
   `id` (`mii-param-dokument-manifest`). A `{{…}}` left in a FHIR `id` is
   not a valid id and the IG Publisher will reject it. **Do not rename the
   file.** Its name is deliberately slug-free, so nothing has to be renamed per
   module: `path-expansion-params` in `sushi-config.yaml` hard-codes the path.
   (The one file in this repository whose *name* does carry a placeholder is the
   IG-level translation catalogue
   `input/translations/de/ImplementationGuide-mii-ig-dokument.po`, which
   **must** be renamed — see `docs/recipes/add-translation.md` §5.)
2. Check the SNOMED CT pin against the wiki table for your CalVer line.
3. Add a `system-version` entry per further code system you bind.

### Generating it from FSH instead

`input/fsh/parameters/manifest.fsh` contains the same resource as a commented-out
FSH `Instance:`. Use **either** the hand-authored JSON here **or** the FSH — never
both, or the IG Publisher sees two resources with the same id. basis keeps the
JSON authoritative and the FSH commented out; this template does the same.

### `CodeSystem-iso3166-2-fragment.json`, `CodeSystem-unsd-m49-fragment.json` — build terminology

The IG Publisher validates the guide's jurisdiction (`urn:iso:std:iso:3166#DE`)
against the FHIR jurisdiction value set, which is composed of ISO 3166-1,
ISO 3166-2 (`urn:iso:std:iso:3166:-2`) and the UN M49 regions. Only when that
succeeds does it render the country flag in the page header. Otherwise the
header falls back to the text "Germany", and every jurisdiction in the QA report
carries a warning. Up to Ontoserver 6.25.3 (until 2026-11-23) SU-TermServ
carried ISO 3166-1 (`urn:iso:std:iso:3166`, version `20240629`), but neither
ISO 3166-2 under that URL nor UN M49. These two `content: fragment` code systems
supply just enough content (one subdivision, the world/Europe regions) for the
server to evaluate the value set. Since its upgrade to Ontoserver 6.32.1 on
2026-11-24, SU-TermServ lists no ISO 3166 at all. Until the server carries it
again, every jurisdiction gets the warning "A definition for CodeSystem
'urn:iso:std:iso:3166' could not be found" and the header shows "Germany", as in
the other KDS modules, which ship no ISO 3166 copy either. They are build terminology, not module content: the normative
codes belong to ISO and the UN, and the fragments are excluded from the module's
own code-system table on `code-systems.md`.

**Mind the side effect.** Everything in this directory goes into the published
package, and the IG Publisher stamps each resource with the module version (the
fragments are published as e.g. `urn:iso:std:iso:3166:-2|2027.0.0-ballot.2`). A
copy under a foreign canonical therefore competes with the real code system on
any terminology server that loads the package and also carries the real one.
Ontoserver, which SU-TermServ runs, cannot pick a default between a date-like
version and the module version. That is why the former ISO 3166-1 fragment was removed: once
SU-TermServ carried the real ISO 3166-1, the copy broke the jurisdiction
validation of other modules
([#67](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/67)).
Remove the two remaining fragments, and their `special-url` and `resources`
entries in `sushi-config.yaml`, as soon as SU-TermServ carries ISO 3166-2 under
`urn:iso:std:iso:3166:-2` and UN M49.

Builds without the SU-TermServ certificate fall back to `tx.fhir.de`. That
server carries ISO 3166-1 and ISO 3166-2, but no UN M49 (checked December
2026). CI uses SU-TermServ; see above for its current state.
