# Guidance - MII IG Dokument v2027.0.0-ballot.2

## Guidance

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

This section collects the domain guidance for implementing and using the **Dokument** module.

The [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md) is intended to enable the interoperable use of documents from clinical routine, both internally and externally. The defined metadata supports the discoverability, selection and further processing of these documents. However, documents from clinical routine form a very heterogeneous group. A large number of different source systems, historically grown structures and terminologies — for example internal in-house codes for categorizing document types — prevent effective use both locally and across sites.

### Usage Scenarios

#### Internal Document Use

![](InterneDokumentennutzung.svg)

**Internal document use** covers the archiving, management and use of clinical documents within a hospital or clinical institution. The data integration centers (`Standort`, "site") are the central instances for data management in this scenario.

##### Archiving and Discoverability of Clinical Documents

Data integration centers should be able to archive clinical documents together with their metadata (`Dokument archivieren`, "archive document") and make them discoverable (`Dokumentenarchiv navigieren`, "navigate document archive"). The metadata described in the [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md) includes, among other things:

* document type (e.g. physician's letter, findings report),
* identifier (e.g. unique IDs),
* creation date,
* author, and
* association with a patient.

The standardized description of this metadata enables efficient navigation of the archive. Physicians and other clinical users can query documents in a targeted way (`Hausinterne Anfragen bearbeiten`, "process in-house requests") and search them to find relevant information.

##### Converting Existing Documents

A further important aspect of **internal document use** is the conversion (`Dokument konvertieren`, "convert document") of clinical documents and metadata that exist according to other interoperability standards (e.g. HL7 CDA, gematik ISiK, KBV MIO) into a dataset conforming to the [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md). This conversion ensures that older documents, or documents produced differently, and their metadata can also be integrated and managed consistently.

##### Use by Researchers: Annotation and Pseudonymization

Besides the purposes described above, **internal document use** also plays a role in research. As part of Natural Language Processing (NLP) processes, researchers can store intermediate results and processing steps according to the [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md) (`Dokument verarbeiten`, "process document"). For example, the intermediate results of individual, successively building processing steps can be linked to one another and documented (`Dokument pseudonymisieren`, "pseudonymize document"; `Dokument annotieren`, "annotate document"). This supports the traceability and reproducibility of NLP pipelines for researchers.

#### External Document Use

![](ExterneDokumentennutzung.svg)

**External document use** aims at providing clinical documents and their metadata for research purposes. Here, the focus is on use by researchers who want to gain new insights based on the archived data.

Researchers (`Wissenschaftler:in`, "researcher") can access a corpus of clinical documents enriched with metadata (`Kohorte definieren`, "define cohort"). The metadata described according to the [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md) enables targeted selection and filtering of documents (`Daten selektieren`, "select data"). For example, documents of a particular type, from a particular time period, or from a particular cohort can be identified this way.

A central component for researchers is access to data and metadata of clinical documents via the German Portal for Medical Research Data (Forschungsdatenportal für Gesundheit, FDPG). Through it, researchers can submit feasibility queries (`Machbarkeitsanfrage stellen`, "submit feasibility query") to check whether the data needed is available for, e.g., a planned study. The research data portal uses the information stored in the [Dokument profile](StructureDefinition-mii-pr-dokument-dokument.md) to generate its user interfaces. For example, the metadata on document types, identifiers and labels is used to build the forms dynamically.

For data transport, it is recommended to embed the document body in the resource. Files can also be compressed beforehand. Additional files needed for interpreting and reusing the document (e.g. TypeSystem files for semantically annotated documents) can thus also be attached directly.

### Further Reading

* **[Datasets and Descriptions](logical-models.md)** — the module's data elements, described as logical models.
* **[UML Diagrams](uml-diagrams.md)** — the information model decided by the MII National Steering Committee (NSG), which the logical model and the profiles implement.
* **[Guidance for Implementers](implementer-guidance.md)** — technical guidance for DIC implementers.

For the KDS-wide conformance requirements see the [Conformance rules of the Meta module](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance); for the technical artifacts see [Profiles](profiles.md).

