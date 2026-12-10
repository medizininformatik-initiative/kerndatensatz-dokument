# Code Systems - MII IG Dokument v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* **Code Systems**

## Code Systems

This page describes the CodeSystems of the **Dokument** module. The ValueSets built on them are described on the [Value Sets](value-sets.md) page.

> **Important:** CodeSystem resources of external terminologies (e.g. ICD-10-GM, OPS, SNOMED CT) are **not** published in this module; they are obtained from the central KDS terminology service (SU-TermServ): [https://mii-termserv.de/](https://mii-termserv.de/).

The following sections describe the CodeSystems defined in this module; license information on external terminologies is held by the respective publishers (see [Copyright and License](index.md#copyright-and-license)).

-------

The CodeSystems defined in this module, read from the package at build time (description in the resource's source language):

| | | |
| :--- | :--- | :--- |
| CodeSystem | Status | Description |
| [MII_CS_Dokument_NLP_Processing_Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) | active | Status der NLP-Verarbeitung des referenzierten Dokuments |
| [MII_CS_Meta_Projekt](CodeSystem-mii-cs-meta-projekt.md) | active | Projekte der Medizininformatik-Initiative. Enthalten sind die auf der MII-Website unter „Use Cases und Projekte“ geführten konsortienübergreifenden Projekte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte werden bei Bedarf mit einer neuen Version ergänzt. Codes bleiben nach dem Ende eines Projekts gültig. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. |

### Classification of NLP processing results

The concepts of the CodeSystem [MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) are shown below; the corresponding ValueSet is [MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.md) (see also the extension [NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.md)).

### Projects of the MII

The CodeSystem [MII CS Meta Projekt](CodeSystem-mii-cs-meta-projekt.md) lists projects of the Medical Informatics Initiative. The profile uses it to name the origin project of a document (see [Origin project](implementer-guidance.md#origin-project)); the corresponding ValueSet is [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md).

* **Scope.** It contains the cross-consortium projects listed on the MII website under "Use Cases und Projekte" (as of 9 December 2026). Consortia, consortium-specific use cases and junior research groups are not included. Further projects are added with a new version; a code stays valid after its project has ended.
* **Codes.** A code is the project acronym in upper case, with the letters A–Z, the digits 0–9 and the hyphen only. The display keeps the spelling of the MII website, and the definition is the official project title.
* **Home.** The CodeSystem is defined in this module for now and is meant to move to the Meta module. It already carries its future canonical URL (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-projekt`), so that the system of stored tags does not change at the move. This module's copy is removed when the Meta module publishes the CodeSystem.

The ValueSets defined in this module, and those used from other specifications, are described on the [Value Sets](value-sets.md) page.

