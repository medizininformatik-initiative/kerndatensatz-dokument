<!-- markdownlint-disable MD041 -->

The logical data models of the **Dokument** module describe the domain dataset independently of its concrete FHIR representation.

The information model decided by the MII National Steering Committee (NSG) is shown on the [UML Diagrams](uml-diagrams.html) page; it is binding for this module. The logical model represents it as a FHIR Logical Model, and the FHIR profile implements it:

[MII LM Dokument](StructureDefinition-mii-lm-dokument.html)

The element *Herkunftsprojekt* is the exception: it is a proposed addition that has been submitted to the NSG but not yet decided; the diagram already includes it (see [Origin project](implementer-guidance.html#origin-project)).

### Element dictionary

The following dictionary lists every element of the logical model with its path and description.

{% include StructureDefinition-mii-lm-dokument-dict-en.xhtml %}

The logical model takes over the data elements of the information model with their data types and cardinalities. The abstract *Anhang* (attachment) of the information model is either *Binärdaten* (binary data) or *Verweis* (reference); the logical model represents this as exactly one of `Daten` and `DokumentenUrl` (constraint `mii-iv-dokument-anhang`). For every element of the logical model there is a 1:1 mapping onto an element of the FHIR resource (see below). The dataset of the module is also recorded in [ART DECOR](https://art-decor.org/ad/#/mide-/datasets/dataset/2.16.840.1.113883.3.1937.777.24.1.1/2018-06-05T12:44:12/concept/2.16.840.1.113883.3.1937.777.24.2.3740/2024-06-07T10:17:01); where it differs from the information model, the information model applies.

### Mapping to the FHIR resource

The IG Publisher does not render this element-to-resource mapping on the Logical Model's artifact page (the "Mappings" tab stays empty there). The following table therefore lists it here.

<!-- Generated at build time from the logical model in package.db (publisher sql
     directive over the differential and its mii-map-dokument mapping). The
     description is the English translation extension on each element's
     definition, falling back to the German definition. Source of truth:
     input/fsh/logical-model/mii-lm-dokument.fsh + mii-map-dokument.fsh. -->
{% sql {
 "query" : "select replace(json_extract(e.value,'$.path'),'mii-lm-dokument.','') as Element, (select json_extract(m.value,'$.map') from json_each(e.value,'$.mapping') m where json_extract(m.value,'$.identity')='mii-map-dokument') as Mapping, coalesce((select (select json_extract(c.value,'$.valueString') from json_each(t.value,'$.extension') c where json_extract(c.value,'$.url')='content') from json_each(e.value,'$._definition.extension') t where json_extract(t.value,'$.url')='http://hl7.org/fhir/StructureDefinition/translation' and exists (select 1 from json_each(t.value,'$.extension') l where json_extract(l.value,'$.url')='lang' and json_extract(l.value,'$.valueCode')='en')), json_extract(e.value,'$.definition')) as Definition from Resources r, json_each(r.Json,'$.differential.element') e where r.Id='mii-lm-dokument' and json_extract(e.value,'$.path') <> 'mii-lm-dokument'",
 "class" : "grid sql-table",
 "columns" : [
  { "title" : "Logical dataset element", "type" : "text", "source" : "Element" },
  { "title" : "FHIR mapping", "type" : "text", "source" : "Mapping" },
  { "title" : "Description", "type" : "markdown", "source" : "Definition" }
 ]
} %}

### Where the FHIR profile differs from the information model

The FHIR profile differs from the information model at the following elements (see also the [Compatibility](kompatibilitaet.html) page). The last column states the decision on each difference:

| Information model | FHIR profile | Decision |
| --- | --- | --- |
| *Businessidentifikator* 0..1 | `identifier` 0..* | The profile stays at 0..\*: restricting it to 0..1 would make data with several identifiers invalid. A change of the information model to 0..\* is to be proposed to the NSG. |
| *Patient* refers to Patient or PatientPseudonymisiert of the Person module (base module) | `subject` also allows any `Patient` | Intended: existing data that refer to other `Patient` resources stay valid. |
| *Gesundheitseinrichtungskontakt* refers to an encounter of the Fall module (base module) | `context.encounter` also allows any `Encounter` | Intended: existing data that refer to other `Encounter` resources stay valid. |
| *Beziehungsreferenz* refers to a *Dokument* | `relatesTo.target` allows any `DocumentReference` | Intended: existing data that refer to other `DocumentReference` resources stay valid. |
| no counterpart; *Dokumentenformat* is the MIME type | `content.format` is an additional Must Support element | The profile keeps the element. A model element for the format code is to be proposed to the NSG. |
| *Herkunftsprojekt* 0..*, a proposed addition | optional slice `meta.tag:herkunftsprojekt` (see [Origin project](implementer-guidance.html#origin-project)) | Submitted to the NSG; the decision is pending. |
| *NLP Processing Status* 0..\*, one *Status* each | several statuses may also be given as several codings of one `nlp-processing-status` extension (see [Several statuses](StructureDefinition-mii-ex-dokument-nlp-processing-status.html#several-statuses)) | Both forms stay valid. |
{: .grid}
