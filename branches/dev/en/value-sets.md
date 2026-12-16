# Value Sets - MII IG Dokument v2027.0.0-ballot.2

## Value Sets

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

This page describes the ValueSets of the **Dokument** module. For general guidance on using codes, see [FHIR Terminology](http://hl7.org/fhir/R4/terminologies.html); the code systems the sets draw from are described on the [Code Systems](code-systems.md) page.

> **Expansions:** ValueSet expansions in this guide are produced by a FHIR terminology server — SU-TermServ if the client certificate is configured, otherwise the public server of HL7 Deutschland, `tx.fhir.de` (in which case some KDS-specific ValueSets may not expand completely).

SNOMED CT content of this module uses the **German Edition, version 20261115** (`http://snomed.info/sct/11000274103/version/20261115`), the national edition of SNOMED CT for Germany published by BfArM; it contains the content of the International Edition. The version is fixed, as the MII Terminology Version Policy requires for a release; the pin is anchored in the expansion manifest (`Parameters/mii-param-dokument-manifest`) and in the ValueSet definitions themselves.

The [policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) names the German Edition 20261115 for the 2027 releases; this module follows it.

-------

### Defined ValueSets

Overview of the module's own ValueSets, read from the package at build time (descriptions in the resources' source language):

| | | |
| :--- | :--- | :--- |
| ValueSet | Status | Description |
| [MII_VS_Dokument_Einrichtungsart](ValueSet-mii-vs-dokument-einrichtungsart.md) | active | ValueSet zur Art der erzeugenden Einrichtung eines Dokuments |
| [MII_VS_Dokument_Fachgebiet](ValueSet-mii-vs-dokument-fachgebiet.md) | active | ValueSet zum erzeugenden Fachgebiet eines Dokuments |
| [MII_VS_Dokument_Format_Code](ValueSet-mii-vs-dokument-format-code.md) | active | ValueSet zum (komplexen) Format Code eines Dokuments |
| [MII_VS_Dokument_Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md) | active | Projekte, die als Herkunftsprojekt einer Dokumentenressource angegeben werden können |
| [MII_VS_Dokument_NLP_Processing_Status](ValueSet-mii-vs-dokument-nlp-processing-status.md) | active | ValueSet zum Status der NLP-Verarbeitung des referenzierten Dokuments |
| [MII_VS_Dokument_SCT_Dokument_Kategorie](ValueSet-mii-vs-dokument-sct-dokument-kategorie.md) | active | SNOMED CT ValueSet zur Kategorie (oder Klasse) eines Dokuments |
| [MII_VS_Dokument_SCT_Dokument_Typ](ValueSet-mii-vs-dokument-sct-dokument-typ.md) | active | SNOMED CT ValueSet zum Typ eines Dokuments |

The following ValueSets are defined in this module itself.

#### Document types

To narrow down the possible codes, the following restriction was made with regard to the selection:

* SNOMED CT codes below (descendants of) the code `229059009 | Document type code`

The ValueSet created for this MII KDS module contains exclusively these codes.

See [MII VS Dokument SCT Dokument Typ](ValueSet-mii-vs-dokument-sct-dokument-typ.md).

#### Document classes

To narrow down the possible codes, the following restriction was made with regard to the selection:

* SNOMED CT codes below (descendants of) the code `424545009 | Record composition (record artifact)`

The ValueSet created for this MII KDS module contains exclusively these codes.

See [MII VS Dokument SCT Dokument Kategorie](ValueSet-mii-vs-dokument-sct-dokument-kategorie.md).

#### Format codes

To narrow down the possible codes, the following restriction was made with regard to the selection:

* IHE XDS format codes from `http://ihe.net/fhir/ihe.formatcode.fhir/ValueSet/formatcode`
* IHE-D XDS format codes from `http://ihe-d.de/ValueSets/IHEXDSformatCodeDE`

See [MII VS Dokument Format Code](ValueSet-mii-vs-dokument-format-code.md).

### Logical Definition (CLD)

#### Facility types

To narrow down the possible codes, the following restriction was made with regard to the selection:

* SNOMED CT codes below (descendants of) the code `440654001 | Inpatient environment (environment)`
* SNOMED CT codes below (descendants of) the code `440655000 | Outpatient environment (environment)`
* SNOMED CT codes below (descendants of) the code `43741000 | Site of care (environment)`
* IHE-D XDS healthcare facility type codes from `http://ihe-d.de/ValueSets/IHEXDShealthcareFacilityTypeCode`

The ValueSet created for this MII KDS module contains exclusively these codes.

See [MII VS Dokument Einrichtungsart](ValueSet-mii-vs-dokument-einrichtungsart.md).

#### Clinical specialties

To narrow down the possible codes, the following restriction was made with regard to the selection:

* SNOMED CT codes below (descendants of) the code `394733009 | Medical specialty (qualifier value)`
* IHE-D XDS practice setting codes from `http://ihe-d.de/ValueSets/IHEXDSpracticeSettingCode`

The ValueSet created for this MII KDS module contains exclusively these codes.

See [MII VS Dokument Fachgebiet](ValueSet-mii-vs-dokument-fachgebiet.md).

#### NLP processing status

The ValueSet [MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.md) collects the concepts of the module's own CodeSystem [MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md); it is bound by the extension [NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.md).

### Logical Definition (CLD)

#### Origin project

The ValueSet [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md) includes all codes of the CodeSystem [MII CS Meta Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.md). The profile binds it (required) to the optional slice `meta.tag:herkunftsprojekt` (see [Origin project](implementer-guidance.md#origin-project)).

### Logical Definition (CLD)

-------

### Used ValueSets

#### General information

The following terminologies form the core of the clinical document classification in the DOKUMENT module:

* [Klinische Dokumentenklasse-Liste (KDL)](https://simplifier.net/kdl) - this is the recommendation
* IHE XDS ValueSets (e.g. [TypeCode](https://wiki.hl7.de/index.php?title=Ihevs:DocumentEntry.typeCode), [ClassCode](https://wiki.hl7.de/index.php?title=Ihevs:DocumentEntry.classCode), [HealthcareFacilityTypeCode](https://wiki.hl7.de/index.php?title=Ihevs:DocumentEntry.healthcareFacilityTypeCode), [PracticeSettingCode](https://wiki.hl7.de/index.php?title=Ihevs:DocumentEntry.PracticeSettingCode))
* Optional: SNOMED CT for a more specific classification of the clinical documents or of the associated medical domain

#### HL7 base profile R4

For the ValueSets declared in the FHIR R4 base profile, the following recommendations apply in addition:

| | |
| :--- | :--- |
| [document-reference-status](https://www.hl7.org/fhir/R4/valueset-document-reference-status.html) | HL7 base profile, usually:`current` |
| [composition-status](https://www.hl7.org/fhir/R4/valueset-composition-status.html) | HL7 base profile, usually`final` |
| [document.relationship-type](https://www.hl7.org/fhir/R4/valueset-document-relationship-type.html) | HL7 base profile, usually:`transforms`or`appends` |
| [security-labels](https://www.hl7.org/fhir/R4/valueset-security-labels.html) | We recommend, also for ISiK compatibility, at least the use of the HL7 base profile subset from http://terminology.hl7.org/CodeSystem/v3-Confidentiality, e.g.`N`(normal) for patient-related documents;`R`(restricted) and`V`(very restricted) for particularly sensitive content |
| [mimetypes](https://www.hl7.org/fhir/R4/valueset-mimetypes.html) | HL7 base profile, e.g.`text/plain` |
| [languages](https://www.hl7.org/fhir/R4/valueset-languages.html) | HL7 base profile, e.g.`de`or`de-DE` |
| content.format | No separate recommendation, but ISiK possible |
| context.event | No separate recommendation, but ISiK possible |
| context.facilityType | Recommendation per the[German base profiles](https://simplifier.net/packages/de.basisprofil.r4/1.6.0), usually`KHS` |
| context.practiceSetting | No separate recommendation, but ISiK possible |

