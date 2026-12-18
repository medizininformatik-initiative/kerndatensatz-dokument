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
line; the `2027.0.0` ballot releases pin the International Edition
`20260701` (see
[#70](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/70)).
The policy names the German Edition `20261115` for the 2027 releases
(`v2027.*`); this module follows it.
When the module moves to a later CalVer line, look the version up in the wiki
table and update **both** pin sites:

- this file (`Parameters-expansion-manifest.json`), and
- the six `$SCT|…/version/<yyyymmdd>` includes in
  `input/fsh/terminology/mii-vs-dokument-{sct-dokument-typ,sct-dokument-kategorie,einrichtungsart,fachgebiet}.fsh`
  — the ValueSets inline the version; the `$SCT` alias in
  `input/fsh/aliases.fsh` carries none.

Do not guess a version — if the wiki has no row for the CalVer line yet, ask the
MII Taskforce Core Data Set / the Interoperability Working Group before releasing.

The second pin, `artifact-version-policy-codes|3.0.0`, is the code system behind
the CRMI version-policy extension that `sushi-config.yaml` puts on the
ImplementationGuide resource (the RuleSets in `input/fsh/rulesets/crmi.fsh` are
provided but not yet applied to the individual artifacts; basis pins the code
system the same way). Add a `system-version` entry for every
further code system the module's value sets expand against — e.g. basis also
pins `http://hl7.org/fhir/encounter-status|4.0.1` because its Encounter profile
binds to it.

The file claims the CRMI profile with its version,
`crmi-manifestparameters|3.0.0-ballot`: if another package brings a second CRMI
version into the dependency tree, an unversioned URL matches both (QA warning
"multiple different potential matches"). When the
`hl7.fhir.uv.crmi` pin in `sushi-config.yaml` moves, move this version with it.

The policy governs **ValueSet expansion**. MII profiles do not currently require
`Coding.version` for SNOMED CT in instance data (they do for ICD-10-GM, OPS and
ATC).

### How it is wired

Three places in `sushi-config.yaml` reference this file — all three are active:

| Where | What it does |
|---|---|
| `extension:` → `cqf-expansionParameters` | the IG resource points at the manifest (`Parameters/mii-param-dokument-manifest`) |
| `parameters:` → `path-expansion-params` | tells the IG Publisher which file to read the pins from |
| `parameters:` → `pin-manifest` | names the manifest whose pins are written into the built package |

### `CodeSystem-iso3166-2-fragment.json`, `CodeSystem-unsd-m49-fragment.json` — build terminology

The IG Publisher validates the guide's jurisdiction (`urn:iso:std:iso:3166#DE`)
against the FHIR jurisdiction value set, which is composed of ISO 3166-1,
ISO 3166-2 (`urn:iso:std:iso:3166:-2`) and the UN M49 regions. Only when that
succeeds does it render the country flag in the page header. Otherwise the
header falls back to the text "Germany", and every jurisdiction in the QA report
carries a warning. SU-TermServ carries ISO 3166-1 (`urn:iso:std:iso:3166`,
version `20240629`), but neither ISO 3166-2 under that URL nor UN M49 (as of the
`2027.0.0` release build, 2026-12-18). These two `content: fragment` code systems
supply just enough content (one subdivision, the world/Europe regions) for the
server to evaluate the value set. The QA report of `2027.0.0` has no jurisdiction
warning, and the page header shows the flag. The fragments are build terminology,
not module content: the normative codes belong to ISO and the UN, and the
fragments are excluded from the module's own code-system table on
`code-systems.md`.

**Mind the side effect.** Everything in this directory goes into the published
package, and the IG Publisher stamps each resource with the module version (the
fragments are published as e.g. `urn:iso:std:iso:3166:-2|2027.0.0`). A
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
2026). CI uses SU-TermServ.
