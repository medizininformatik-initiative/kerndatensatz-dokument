# Code Systems - MII IG Dokument v2027.0.0-ballot.2

## Code Systems

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

This page describes the CodeSystems of the **Dokument** module. The ValueSets built on them are described on the [Value Sets](value-sets.md) page.

> **Important:** CodeSystem resources of external terminologies (e.g. ICD-10-GM, OPS, SNOMED CT) are **not** published in this module; they are obtained from the central KDS terminology service (SU-TermServ): [https://mii-termserv.de/](https://mii-termserv.de/).

The following sections describe the CodeSystems defined in this module; license information on external terminologies is held by the respective publishers (see [Copyright and License](index.md#copyright-and-license)).

-------

The CodeSystems defined in this module, read from the package at build time (description in the resource's source language):

| | | |
| :--- | :--- | :--- |
| CodeSystem | Status | Description |
| [MII_CS_Dokument_NLP_Processing_Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) | active | Status der NLP-Verarbeitung des referenzierten Dokuments |
| [MII_CS_Meta_Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.md) | active | Herkunftsprojekte: Projekte, in deren Rahmen Ressourcen erzeugt oder aufbereitet werden, unabhängig von der fördernden Initiative. Den Erstbestand bilden die konsortienübergreifenden Projekte, wie sie die Website der Medizininformatik-Initiative unter „Use Cases und Projekte“ führte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte, auch anderer Initiativen, werden bei Bedarf mit einer neuen Version ergänzt. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. Ein Code bleibt bestehen, wenn sein Projekt umbenannt wird, in eine neue Förderphase geht oder die Initiative wechselt; frühere und abweichende Kurznamen stehen als Designation. Ein Folgeprojekt, das als eigenes Projekt neben seinem Vorgänger geführt wird, erhält einen eigenen Code. Codes bleiben nach dem Ende eines Projekts gültig. |

### Classification of NLP processing results

The concepts of the CodeSystem [MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) are shown below; the corresponding ValueSet is [MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.md) (see also the extension [NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.md)).

### Origin projects

The CodeSystem [MII CS Meta Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.md) lists projects in which resources are created or prepared, whichever initiative funds them. The profile uses it to name the origin project of a document (see [Origin project](implementer-guidance.md#origin-project)); the corresponding ValueSet is [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md).

* **Scope.** The list starts with the cross-consortium projects that the website of the Medical Informatics Initiative listed under "Use Cases und Projekte" on 9 December 2026. Consortia, consortium-specific use cases and junior research groups are not included. Further projects, also of other initiatives, are added with a new version; a code stays valid after its project has ended.
* **Codes.** A code is the project acronym in upper case, with the letters A–Z, the digits 0–9 and the hyphen only. The display is the current spelling of the project name, and the definition is the official project title.
* **Stable codes.** A code stays the same when its project is renamed, enters a new funding phase or moves to another initiative, so documents tagged before the change are still found with the same code. Earlier and other short names are kept as designations, for example **MiHUBx**, the name of **MiHUB** until 
1. A follow-up project that is listed as a project of its own beside its predecessor gets a code of its own, for example**INTERPOLAR**after**POLAR_MI**.
 
* **Home.** The CodeSystem is defined in this module for now and is meant to move to the Meta module. Maintenance and move are agreed with the Taskforce Metadaten; the move follows after the joint KDS release 2027. It already carries its future canonical URL (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt`), so that the system of stored tags does not change at the move. This module's copy is removed when the Meta module publishes the CodeSystem.

The ValueSets defined in this module, and those used from other specifications, are described on the [Value Sets](value-sets.md) page.

