<!-- markdownlint-disable MD041 -->
<!-- Default-language page (English, EN-first). German translation:
     input/translations/de/pagecontent/changes.md — keep both files in step.
     Structure ported from kerndatensatz-basis input/pagecontent/changes.md
     (branch main) — one section per version, newest first — and from the MII IG
     release-notes template
     (kerndatensatz-meta/implementation-guides/MedizininformatikInitiative-ImplementationGuide-Template/
     MII-IG-Modul--Modul/Release-notes.page.md), which prescribes Keep a Changelog.

     Maintenance rule: add a new `### Version <x>` section on top for every
     release, in BOTH languages, as part of the release pull request. Never edit
     a released section afterwards. -->

This page contains a changelog describing the changes between versions.

It records the changes between the released versions of the
**Dokument** module, newest version first, and follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the KDS calendar
versioning scheme described on the [Versioning](version-history.html) page.

Each version gets its own section with the release date and the changes grouped
by category:

* **Added** — new profiles, extensions, value sets, search parameters, pages.
* **Changed** — modified constraints, bindings, guidance or documentation.
* **Deprecated** — artifacts that still exist but should no longer be used.
* **Removed** — artifacts that were withdrawn.
* **Fixed** — corrections of defects.
* **Security** — changes with a security or data-protection impact.

Leave out the categories with nothing to report. Where a change is driven by an
issue or a pull request, link it.

<div class="ig-highlight ig-highlight-red">
<p><b>Breaking changes MUST be reported and explained</b></p>
<p>A version section that contains a breaking change is not complete until it
answers, explicitly and in this changelog:</p>
<ul>
<li><b>What exactly changed</b> between the two versions — the artifact, the
element, the old and the new constraint (not just "profile X was revised").</li>
<li><b>What it means for existing data:</b> does data that conformed to the
previous version still validate against the new one? If not, which resources
and elements are affected, and how does the failure show up?</li>
<li><b>What implementers should do:</b> the authors' recommendation for
migrating existing data to the new version — transformation steps, default
values, re-coding guidance — or an explicit statement that no migration path
is provided and why.</li>
</ul>
<p><b>What counts as breaking</b> — treat a change as breaking if it does any
of the following, even when it looks small: tightens a cardinality
(<code>0..*</code> → <code>1..1</code>), raises a binding strength (example →
required), removes codes from a required value set, removes or renames an
element or a slice, narrows a type, adds an invariant or a must-support
obligation, or changes a canonical URL. When in doubt, report it as
breaking.</p>
<p><b>Breaking for whom:</b> state both perspectives — <i>stored data</i>
(instances valid against the old version) and <i>implementations</i> (clients
and servers built against it; a removed search parameter breaks
implementations while every stored instance stays valid).</p>
<p><b>The version number will not warn anyone.</b> The KDS calendar versioning
scheme (<code>YYYY.n.n</code>) carries no major-version signal the way SemVer
does — this changelog section is the <i>only</i> warning a reader gets.</p>
<p><b>Link the technical delta.</b> The IG Publisher's version comparison
(<code>version-comparison</code> in <code>sushi-config.yaml</code>, currently
set to 2026.0.1 — see the
<a href="version-history.html">Versioning</a> page for the setup and its
prerequisites); it publishes a
machine-generated comparison at
<code>comparison-v&lt;previous&gt;/index.html</code>. Link it from the version
section, so the prose explanation and the technical diff sit side by side.</p>
<p>Mark such entries clearly (for example, prefix them with
<b>BREAKING:</b>) so a reader scanning the section cannot miss them.</p>
</div>

---

### Version 2027.0.1

**Date** 2026-12-18 · **Status** release (release 2027)

Corrects the package of [2027.0.0](#version-202700). Profiles, extensions,
value sets, code systems, examples and dependencies are unchanged apart from
version and date, so data that conforms to 2027.0.0 also conforms to 2027.0.1.
Adjust a `meta.profile` that is pinned to `|2027.0.0`.

#### Fixed

* **Package** — the package `2027.0.0` on Simplifier, on packages.fhir.org and
  in the GitHub Release is a build package: its `package.json` gives a `file://`
  address instead of the address of this guide and is marked
  `notForPublication`. Links that other guides generate from it can be broken.
  Use `2027.0.1` instead of `2027.0.0`. The package `2027.0.0-rc.1` has the
  same defect; the packages offered on this website do not

#### Known issues

* Unchanged from [2027.0.0](#version-202700)

---

### Version 2027.0.0

**Date** 2026-12-18 · **Status** release (release 2027)

Final version of release 2027, built against the released Meta 2027.0.0 and
Base 2027.0.0 modules. It contains the release candidate
[2027.0.0-rc.1](#version-202700-rc1) and the following changes. The profiles
are unchanged; among the dependencies only `ihe.formatcode.fhir` changes.
The version comparison against 2026.0.1 is configured, but produces a report
only once the MII website serves the publication history at the canonical URL
(see [Versioning](version-history.html)).

#### Changed

* **Status** — the guide has the status `active` instead of `draft`; so has
  the example scenario of the NLP pipeline
* **Contacts** — Marcel Susky (MIRACUM/DigiHub MiHUB) replaces Jakob Faller
  as domain contact on the [home page](index.html); Jakob Faller no longer leads
  the module
* **Language** — the guide renders in English by default again, with German
  as the translation on `/de/`, as up to `2027.0.0-ballot.2`; only
  `2027.0.0-rc.1` rendered in German by default. Browsers in a language
  other than German or English land on the English version;
  `ImplementationGuide.language` is `en`, and the page titles in the
  ImplementationGuide resource are English
  ([#131](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/131))
* **English texts of the artifacts** — the English texts of the logical
  model, the ExampleScenario, the CodeSystem and the extension for the NLP
  processing status are translation extensions in the FSH instead of
  translation catalogues; the texts are unchanged. The mapping table on the
  [Logical Models](logical-models.html) page still shows the English
  definitions, now read from the translation extensions
  ([#131](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/131))
* **Profile overview** — the [Profiles](profiles.html) page lists, below
  the differential and the snapshot, the seven invariants
  `MII_PR_Dokument_Dokument` defines itself (`mii-iv-dokument-dokument-type`,
  `mii-iv-dokument-dokument-category`, `mii-iv-dokument-nlp-1` to `-nlp-5`);
  for the inherited rules it links to the artifact page
  ([#124](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/124))
* **Dependency** — `ihe.formatcode.fhir` 1.4.0 → 1.6.0; the `formatcode`
  CodeSystem and ValueSet are the same in both versions
  ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **ImplementationGuide page** — shows the guide's expansion parameters; the
  CapabilityStatement's description no longer starts with whitespace
  ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **QA** — the remaining warnings are suppressed with a justification in
  `input/ignoreWarnings.txt` ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **Version comparison** — `version-comparison: "2026.0.1"` is set
  ([#128](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/128))

#### Known issues

* **eventCodeList** — unchanged from 2027.0.0-rc.1
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Format code** — also affects 2027.0.0-rc.1: the ValueSet
  `MII_VS_Dokument_Format_Code` cannot be expanded: `IHEXDSformatCodeINTL` from `de.ihe-d.terminology` 3.0.1 includes
  a code from `urn:dicom:uid`, which neither SU-TermServ nor tx.fhir.org
  knows. The value set's page therefore shows no expansion; the replacement by
  `ihe-de.iti.xds-vs` is pending, as for the eventCodeList issue
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Annotations in the NLP example** — unchanged from 2027.0.0-rc.1
  ([#103](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/103))

---

### Version 2027.0.0-rc.1

**Date** 2026-12-17 · **Status** release candidate 1 (release 2027)

First release candidate of release 2027, built against the released Meta
2027.0.0 and Base 2027.0.0 modules. It supersedes `2027.0.0-ballot.2`; the
final version `2027.0.0` follows on the date the TF KDS sets. There is no
machine-generated version comparison for this version (see
[Versioning](version-history.html)).

#### Added

* **Origin project (Herkunftsprojekt)** — new code system
  `MII_CS_Meta_Herkunftsprojekt`
  (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt`,
  30 projects) and value set `MII_VS_Dokument_Herkunftsprojekt`. The profile
  `MII_PR_Dokument_Dokument` gets the optional slice
  `meta.tag:herkunftsprojekt` (0..\*, not must support, binding required; the
  the slicing is open), the logical model and the information model get the
  attribute Herkunftsprojekt (0..\*). The three derived documents of the NLP
  example carry the tag `GEMTEX`. The code system already carries its URL in
  the Meta module, which it moves to after release 2027. Existing resources
  stay valid. The attribute is submitted to the NSG, the decision is pending
  (see Known issues)
  ([#98](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/98),
  [#92](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/92))
* **BREAKING: combination rules for the NLP processing status** — five new
  invariants on the root of `MII_PR_Dokument_Dokument`, all with severity
  warning (best practice), check the statuses across all codings and
  repetitions: `mii-iv-dokument-nlp-1` (`unprocessed` not with any other
  status), `-nlp-2` (each status only once), `-nlp-3` (`format-change` and
  `content-change` only with `preprocessed`), `-nlp-4` (`preanno`, `deid` and
  `semantic` only with `annotated`), `-nlp-5` (`preanno` with `deid` or
  `semantic`). Stored data stays valid; data following the 2026.0.x examples
  gets warnings from nlp-3 or nlp-4. Recommendation: add the broader status
  (`preprocessed` or `annotated`)
  ([#90](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/90))

#### Changed

* **BREAKING: NLP processing status repeatable** — the extension
  `nlp-processing-status` in `MII_PR_Dokument_Dokument` has cardinality 0..\*
  instead of 0..1, as in the NSG information model. All codings of all
  repetitions together describe the state reached; their order carries no
  meaning. Stored data stays valid; implementations that read the extension
  have to evaluate every repetition. In the logical model `MII_LM_Dokument`,
  `Dokumentenbeziehung` is now `Dokumentenbeziehungen` (the element ids below
  it change); new are `Erweiterung`, `NlpProcessingStatus.Status` and the
  invariant `mii-iv-dokument-anhang` (exactly one of Daten and
  DokumentenUrl); the mapping paths point to
  `DocumentReference.content.attachment.*`, for Daten and DokumentenUrl
  to the slices `content:Binaerdaten` and `content:Verweis`
  ([#87](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/87))
* **BREAKING: KDL 2026.0.0** — `dvmd.kdl.r4` 2025.0.1 → 2026.0.0. New are
  AM160114, DG020116 and VL010109, no code is removed; AM010103 is now
  "Kostenübernahme" (was "Kostenübernahmeverlängerung"), the display of
  UB140102 is corrected, AM010206 is deprecated. Codings with the KDL 2025
  display of AM010103 or UB140102 no longer pass the display check of the
  required binding; update the display. ISiK 6.0.0 still depends on KDL 2025
  (see [Compatibility](kompatibilitaet.html))
  ([#77](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/77))
* **SNOMED CT German Edition 20261115** — the value sets Typ, Kategorie,
  Einrichtungsart and Fachgebiet and the expansion manifest take SNOMED CT
  from `http://snomed.info/sct/11000274103/version/20261115` instead of the
  International Edition 20260701, as the Terminology Version Policy sets for
  2027. Typ, Kategorie and Einrichtungsart expand to the same codes,
  Fachgebiet gains 1409616001 and 1409617005
  ([#94](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/94),
  [#110](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/110))
* **Dependencies** — `kerndatensatz.meta` 2027.0.0 and `kerndatensatz.base`
  2027.0.0 (both were 2027.0.0-ballot); `hl7.fhir.uv.crmi` 3.0.0-ballot (was
  2.0.0), `hl7.terminology.r4` 7.5.0 (was 7.1.0) and
  `hl7.fhir.uv.extensions.r4` 5.4.1 (was 5.2.0), as in the Meta module. The
  three search parameters used from Meta are unchanged apart from version and
  date
  ([#99](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/99),
  [#106](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/106),
  [#118](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/118)).
  The Base profiles this module references change as follows; none of these
  changes affects this module's artifacts or examples:
  * `MII_PR_Person_Patient`: new optional must-support extension
    `sexParameterForClinicalUse` (0..\*); the binding of
    `recordedSexOrGender.extension:value.value[x]` changes from preferred to
    extensible; the invariant `pat-cnt-2or3-char` on the address slices now
    accepts a country only through the extension `iso21090-codedString` with
    an ISO 3166 alpha-2 code — a tightening at warning level (a plain string or
    an alpha-3 code no longer satisfies it).
  * `MII_PR_Person_PatientPseudonymisiert`: the same change to
    `pat-cnt-2or3-char`.
  * `MII_PR_Fall_KontaktGesundheitseinrichtung`: `hospitalization.admitSource`
    1..1 → 0..1; the slice `location:Bett` is renamed
    `location:Bettenstellplatz`; new invariant `mii-enc-8` (warning: a
    finished ambulatory encounter needs `period.start`). In the published
    snapshot, the `physicalType` binding of the slices `location:Station`,
    `location:Zimmer` and `location:Bettenstellplatz` is now example (core
    value set) instead of extensible (MII value set); the differential is
    unchanged, so this comes from snapshot generation in Base, but validators
    work from the snapshot. `location.physicalType` itself stays extensible.

  Canonicals, names and status of the three profiles are unchanged, and so are
  the references from `MII_PR_Dokument_Dokument` (`subject`,
  `context.encounter`).
* **New transitive dependencies from the BfArM ZTS** — through Base 2027.0.0,
  loading this package with its dependencies now also needs
  `kbv.all.terminology.allergyintolerance` 1.0.0 and
  `bfarm.terminologien.icdo3` 2019.0.0. Both are available only from the BfArM
  central terminology server (<https://terminologien.bfarm.de>) after
  accepting its download conditions, not from package registries or
  Simplifier, and must not be redistributed (see [Downloads](downloads.html))
* **Profile under IG Publisher 3** — the differential of
  `MII_PR_Dokument_Dokument` now states the constraints of the slices of
  `type.coding`, `category.coding` and `content` (`system` and `code` 1..1
  must support, the binding of `format`, element texts) explicitly, because
  IG Publisher 3 no longer carries them into the slices; the snapshot keeps
  the constraints of the previous version
  ([#100](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/100))
* **Element descriptions** — the conformance verbs in the element
  descriptions of `MII_PR_Dokument_Dokument` match the cardinality;
  cardinalities, must-support flags and bindings are unchanged
  ([#79](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/79))
* **NLP example** — the four documents are coded as KDL AD010116
  "Verlegungsbericht" (transfer report, version 2026.0.0) instead of AD010110
  with the text "Durchgangsarztbericht"; `context.event` is E250 "stationäre
  Verlegung" instead of E234; the patient's given and family names are no
  longer swapped; the department encounter has `serviceType` 3600
  "Intensivmedizin" instead of 0900 "Rheumatologie". The original document
  carries the heading "Verlegungsbericht"
  ([#101](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/101),
  [#102](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/102))
* **Deviations from the information model** — the table on the
  [Logical Models](logical-models.html) page gives the decision for each
  deviation; the home page describes the origin project
  ([#112](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/112))
* **German is the default language** — the guide is written in German and
  translated into English, in line with the KDS governance (version 4.0,
  section 4.4). From `2027.0.0-ballot.rc2` to `2027.0.0-ballot.2` English
  was the default language; up to `2027.0.0-ballot.rc1` the guide was German
  only
  ([#52](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/52),
  [#119](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/119)).
  Page addresses do not change; browsers in a language other than German or
  English land on the German version; `ImplementationGuide.language` is `de`
* **Publication** — built with IG Publisher 3.0.11 and the IG template
  `ig-template-mii-kds` 1.4.2
  ([#100](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/100),
  [#104](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/104),
  [#105](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/105),
  [#109](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/109))

#### Removed

* **ISO 3166-1 fragment** — the code system `iso3166-1-fragment`, a partial
  copy of ISO 3166-1 under the foreign canonical `urn:iso:std:iso:3166`, is no
  longer in the package. On SU-TermServ it sat next to the real ISO 3166 and
  broke the `jurisdiction` validation of other modules. The ISO 3166-2 and
  UN M49 fragments stay for now
  ([#80](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/80))

#### Fixed

* **English texts of the resources** — the English pages of the logical
  model, the code system and the extension show English definitions, and the
  ExampleScenario of the NLP pipeline carries English texts in the package.
  Since `2027.0.0-ballot.rc2`, the first version with English pages, these
  places had shown the German texts
* **Language statement of the German pages** — the German pages of
  `2027.0.0-ballot.rc2` to `2027.0.0-ballot.2` named German as the default
  language on the translation information page and in the rc2 section; the
  default language of these versions was English

#### Known issues

* **Origin project** — the attribute is submitted to the NSG, the decision is
  pending. If the NSG decides otherwise, a later release changes or withdraws
  the slice `meta.tag:herkunftsprojekt`; that would be a breaking change
  ([#75](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/75))
* **eventCodeList** — where the DICOM value sets CID 29 and CID 4 cannot be
  resolved (for example on tx.fhir.de), the two NLP examples with
  `context.event` each report an error that E250 is not in the IHE XDS
  eventCodeList; SU-TermServ and tx.fhir.org resolve both value sets. The
  replacement of `de.ihe-d.terminology` by the package `ihe-de.iti.xds-vs` is
  pending
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Annotations in the NLP example** — the archive `Annotat.zip` of the
  annotated document annotates the plain text before de-identification, not
  `De-ID.txt`, which the metadata and the example scenario refer to. This
  also affects `2027.0.0-ballot.2`
  ([#103](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/103))

### Version 2027.0.0-ballot.2

**Date** 2026-09-14 · **Status** ballot release (2027 cycle)

Rebuilds `2027.0.0-ballot` against the **released** Meta and Base ballot
packages. The previous release pinned their release candidates, which were the
newest versions at the time it was prepared; both modules published their final
ballot on 2026-09-10.

* **Dependencies** — `kerndatensatz.meta` and `kerndatensatz.base` both move
  from their release candidates (`2027.0.0-ballot.rc3` and
  `2027.0.0-ballot.rc1`) to `2027.0.0-ballot`.
* **No change to this module's artifacts.** Every resource this module
  references is identical in the released packages apart from its own version
  string: the three `SearchParameter` definitions the CapabilityStatement
  points at, and the `Patient`, `PatientPseudonymisiert` and
  `KontaktGesundheitseinrichtung` profiles the examples use. Nothing was
  removed from either dependency.
* **Supersedes** `2027.0.0-ballot`, which remains resolvable. Ballot against
  this version.

> **Known Issue**: 2 validation errors on examples with `context.event`
> (eventCodeList expansion, upstream defect in `de.ihe-d.terminology 3.0.1`) —
> see
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

### Version 2027.0.0-ballot

**Date** 2026-09-13 · **Status** ballot release (2027 cycle)

The ballot release of the 2027 cycle. Content is that of release candidate 2,
which was published to the package registry and reviewed without change
requests; this version supersedes both candidates and is the one to ballot
against.

* **No changes to the artifacts** relative to `2027.0.0-ballot.rc2` — the
  profile, the extension, the terminologies, the logical model, the
  CapabilityStatement and the examples are identical. Only the version
  identifiers, the publication descriptor and this changelog differ.
* **Supersedes** `2027.0.0-ballot.rc1` and `2027.0.0-ballot.rc2`. Both remain
  resolvable in the package registry; neither should be used for the ballot.

> **Known Issue**: 2 validation errors on examples with `context.event`
> (eventCodeList expansion, upstream defect in `de.ihe-d.terminology 3.0.1`) —
> see
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

### Version 2027.0.0-ballot.rc2

**Date** 2026-09-08 · **Status** ballot release candidate 2 (2027 cycle)

Second candidate of the 2027 ballot version — the rc1 content after the guide's
migration from Simplifier to the HL7 IG Publisher (MII KDS module template
v0.13.1, English as the default language, German translation). No changes to
the profile, the extension, the terminologies or the logical model; the package
content changes through translation extensions (`.po`), the SNOMED CT licence
notice on the four SNOMED value sets, the corrected `supportedProfile` and the
CapabilityStatement's search-parameter references to the Meta module.

* **Guide rebuilt with the IG Publisher** — the template's page structure,
  artifacts rendered inline (profile, extension, value sets, code system,
  mapping), tables generated from the package, the NLP pipeline example
  scenario on the examples page, search parameters with example calls.
* **Dependencies** — `kerndatensatz.base` 2027.0.0-ballot.rc1,
  `kerndatensatz.meta` 2027.0.0-ballot.rc3.
* **CapabilityStatement** — `supportedProfile` points at the Dokument profile
  (rc1: at its own metadata URL); the three module-specific search parameters
  reference the Meta module's SearchParameter definitions.
* **Examples** — level of contact of the Encounter examples with system
  `http://fhir.de/CodeSystem/Kontaktebene`; titles and descriptions for all
  example instances; ExampleScenario of the NLP pipeline.
* **Quality assurance** — publisher errors and warnings resolved or suppressed
  with justification (see `input/ignoreWarnings.txt`); known externally caused
  errors: see the known issue below.

### Version 2027.0.0-ballot.rc1

**Date** 2026-09-01 (publication date of the guide; the RC package was released
in the package registry on 2026-08-28)

#### Added

* **New dependency ISiK Level 6** (`de.gematik.isik 6.0.0`); updated
  dependencies `de.basisprofil.r4 1.6.0`, `hl7.terminology.r4 7.1.0`;
  `hl7.fhir.uv.extensions.r4 5.2.0` now declared explicitly
* Tooling/quality assurance: `advisor.json` added for the validator pipeline,
  quality-control rules updated

#### Changed

* **NLP pipeline examples revised** (the extension
  `MII_EX_Dokument_NLP_Processing_Status` itself has already been included,
  unchanged in content, since 2026.0.1): new example
  `AmandaAlzheimerKlartextDokument` as a plain-text extraction step; the
  original document now provided as DOCX
  (`application/vnd.…wordprocessingml.document`) instead of `text/plain`;
  processing-status codes along the pipeline corrected
  (`annotated`/`preprocessed`/`surrogated` per the illustration, instead of
  uniformly `deid`); the `transforms` chaining of the pipeline steps updated
* **SNOMED CT version pinning** per the MII Terminology Version Policy: all
  SNOMED CT includes (value sets Type, Category, Facility Type, Discipline)
  reference the International Edition
  `http://snomed.info/sct/900000000000207008/version/20260701`

#### Fixed

* **CodeSystem NLP Processing Status**: definition of the `surrogated` concept
  clarified; the CodeSystem's title corrected ("MII CS Dokument …" instead of
  the erroneous "MII VS Dokument …")
* **Logical model `MII_LM_Dokument`** is now shipped with the package (status
  `draft` → `active`; it had previously been excluded by the package build
  filter)

The `MII_PR_Dokument_Dokument` profile, the extension and the
CapabilityStatement are unchanged in content compared to 2026.0.1.

> **Known Issue**: 2 validation errors on examples with `context.event`
> (eventCodeList expansion, an upstream bug in `de.ihe-d.terminology 3.0.1`) —
> see
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

---

### Version 2026.0.1

**Date** 2026-03-11

#### Changed

* Changes dependencies from MII KDS Fall/Person to MII KDS Basis
* Updates dependencies and descriptions to MII KDS module version 2026

#### Fixed

* Corrects incorrect display name on examples for Einrichtungskontakt
  (facility contact)

---

### Version 2026.0.0

**Date** 2025-12-10

#### Added

* Initial release of the MII KDS module Dokument
