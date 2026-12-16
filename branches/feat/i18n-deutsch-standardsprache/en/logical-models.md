# Logical Models - MII IG Dokument v2027.0.0-ballot.2

## Logical Models

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

The logical data models of the **Dokument** module describe the domain dataset independently of its concrete FHIR representation.

The information model decided by the MII National Steering Committee (NSG) is shown on the [UML Diagrams](uml-diagrams.md) page; it is binding for this module. The logical model represents it as a FHIR Logical Model, and the FHIR profile implements it:

[MII LM Dokument](StructureDefinition-mii-lm-dokument.md)

The element **Herkunftsprojekt** is the exception: it is a proposed addition that has been submitted to the NSG but not yet decided; the diagram already includes it (see [Origin project](implementer-guidance.md#origin-project)).

### Element dictionary

The following dictionary lists every element of the logical model with its path and description.

See the [documentation](https://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#data-dictionaries) on how to interpret the contents of this table

The logical model takes over the data elements of the information model with their data types and cardinalities. The abstract **Anhang** (attachment) of the information model is either **Binärdaten** (binary data) or **Verweis** (reference); the logical model represents this as exactly one of `Daten` and `DokumentenUrl` (constraint `mii-iv-dokument-anhang`). For every element of the logical model there is a 1:1 mapping onto an element of the FHIR resource (see below). The dataset of the module is also recorded in [ART DECOR](https://art-decor.org/ad/#/mide-/datasets/dataset/2.16.840.1.113883.3.1937.777.24.1.1/2018-06-05T12:44:12/concept/2.16.840.1.113883.3.1937.777.24.2.3740/2024-06-07T10:17:01); where it differs from the information model, the information model applies.

### Mapping to the FHIR resource

The IG Publisher does not render this element-to-resource mapping on the Logical Model's artifact page (the "Mappings" tab stays empty there). The following table therefore lists it here.

| | | |
| :--- | :--- | :--- |
| Dokument | DocumentReference | Clinical document including metadata, content, creation context and relationships |
| Dokument.Herkunftsprojekt | DocumentReference.meta.tag:herkunftsprojekt | Project in which the document resource was created or prepared, regardless of the funding initiative |
| Dokument.Erweiterung | DocumentReference.extension | Additional information on the document beyond the base resource, e.g. the NLP processing status |
| Dokument.Masteridentifikator | DocumentReference.masterIdentifier | Version-specific unique identifier assigned to the document by the document source |
| Dokument.Businessidentifikator | DocumentReference.identifier | Other version-independent identifier assigned to the document (e.g. by further document-processing systems) |
| Dokument.Dokumentenreferenzstatus | DocumentReference.status | Status of this document reference (current, superseded, or entered in error) |
| Dokument.Dokumentenstatus | DocumentReference.docStatus | Status of the underlying document (preliminary, final, amended, or entered in error) |
| Dokument.Dokumententyp | DocumentReference.type | Type of the referenced document (e.g. history and examination, discharge summary, progress report) |
| Dokument.Dokumentenkategorie | DocumentReference.category | Higher-level category of the referenced document (e.g. physician reports or physician documentation) |
| Dokument.Patient | DocumentReference.subject | Patient to whom the referenced document relates |
| Dokument.Beschreibung | DocumentReference.description | Human-readable description of the referenced document |
| Dokument.Sicherheitsstufe | DocumentReference.securityLabel | Degree of confidentiality/security of the referenced document (e.g. unrestricted, low, moderate, normal, or restricted) |
| Dokument.Dokumentenbeziehungen | DocumentReference.relatesTo | Relationships of the referenced document to other documents |
| Dokument.Dokumentenbeziehungen.Beziehungstyp | DocumentReference.relatesTo.code | Relationship to other documents |
| Dokument.Dokumentenbeziehungen.Beziehungsreferenz | DocumentReference.relatesTo.target | Target of the document relationship |
| Dokument.Anhang | DocumentReference.content | Content of the document with relevant metadata for the attachment: either binary data (base64-encoded data) or a reference (URL); exactly one of Daten and DokumentenUrl must be given |
| Dokument.Anhang.Sprache | DocumentReference.content.attachment.language | Language used in the document |
| Dokument.Anhang.Erstellungsdatum | DocumentReference.content.attachment.creation | Date the document was created |
| Dokument.Anhang.Daten | DocumentReference.content:Binaerdaten.attachment.data | Document as binary data (attachment of type binary data) |
| Dokument.Anhang.DokumentenUrl | DocumentReference.content:Verweis.attachment.url | Reference to the (local) storage location of the document (attachment of type reference) |
| Dokument.Anhang.Dokumentenformat | DocumentReference.content.attachment.contentType | MIME type of the document content |
| Dokument.Kontext | DocumentReference.context | Clinical context in which the document was created |
| Dokument.Kontext.Gesundheitseinrichtungskontakt | DocumentReference.context.encounter | Encounter with the healthcare facility (facility, department or care-unit encounter of the Fall module) associated with the document content |
| Dokument.Kontext.Vorgang | DocumentReference.context.event | Acts or procedures documented in the context |
| Dokument.Kontext.Fachgebiet | DocumentReference.context.practiceSetting | Clinical specialty in which the document content was created |
| Dokument.Kontext.Dokumentationszeitraum | DocumentReference.context.period | Period during which the act or procedure described in the document was performed |
| Dokument.Kontext.Einrichtungsart | DocumentReference.context.facilityType | Type of facility in which the act or procedure was performed on the patient |
| Dokument.NlpProcessingStatus | DocumentReference.extension:nlp-processing-status | Processing status the document has reached in an NLP pipeline; several entries together describe the processing state reached |
| Dokument.NlpProcessingStatus.Status | DocumentReference.extension:nlp-processing-status.value[x] | Reached processing status from the CodeSystem MII CS Dokument NLP Processing Status |

### Where the FHIR profile differs from the information model

The FHIR profile differs from the information model at the following elements (see also the [Compatibility](kompatibilitaet.md) page). The last column states the decision on each difference:

| | | |
| :--- | :--- | :--- |
| **Businessidentifikator**0..1 | `identifier`0..* | The profile stays at 0..*: restricting it to 0..1 would make data with several identifiers invalid. A change of the information model to 0..* is to be proposed to the NSG. |
| **Patient**refers to Patient or PatientPseudonymisiert of the Person module (base module) | `subject`also allows any`Patient` | Intended: existing data that refer to other`Patient`resources stay valid. |
| **Gesundheitseinrichtungskontakt**refers to an encounter of the Fall module (base module) | `context.encounter`also allows any`Encounter` | Intended: existing data that refer to other`Encounter`resources stay valid. |
| **Beziehungsreferenz**refers to a**Dokument** | `relatesTo.target`allows any`DocumentReference` | Intended: existing data that refer to other`DocumentReference`resources stay valid. |
| no counterpart;**Dokumentenformat**is the MIME type | `content.format`is an additional Must Support element | The profile keeps the element. A model element for the format code is to be proposed to the NSG. |
| **Herkunftsprojekt**0..*, a proposed addition | optional slice`meta.tag:herkunftsprojekt`(see[Origin project](implementer-guidance.md#origin-project)) | Submitted to the NSG; the decision is pending. |
| **NLP Processing Status**0..*, one**Status**each | several statuses may also be given as several codings of one`nlp-processing-status`extension (see[Several statuses](StructureDefinition-mii-ex-dokument-nlp-processing-status.md#several-statuses)) | Both forms stay valid. |

