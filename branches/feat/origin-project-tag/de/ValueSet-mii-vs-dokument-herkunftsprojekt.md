# MII VS Dokument Herkunftsprojekt - MII IG Dokument v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* [**Artefaktübersicht**](artifacts.md)
* **MII VS Dokument Herkunftsprojekt**

## ValueSet: MII VS Dokument Herkunftsprojekt 

| | |
| :--- | :--- |
| *Offizielle URL*:https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-herkunftsprojekt | *Version*:2027.0.0-ballot.2 |
| Active Stand: 2026-12-11 | *Maschinenlesbarer Name*:MII_VS_Dokument_Herkunftsprojekt |

 
Projekte, die als Herkunftsprojekt einer Dokumentenressource angegeben werden können 

 **References** 

* [MII PR Dokument Dokument](StructureDefinition-mii-pr-dokument-dokument.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mii-vs-dokument-herkunftsprojekt",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "language" : "de",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-herkunftsprojekt",
  "version" : "2027.0.0-ballot.2",
  "name" : "MII_VS_Dokument_Herkunftsprojekt",
  "title" : "MII VS Dokument Herkunftsprojekt",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-11T17:03:43+00:00",
  "publisher" : "NUM-DIZ",
  "contact" : [{
    "name" : "NUM-DIZ",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.netzwerk-universitaetsmedizin.de"
    }]
  }],
  "description" : "Projekte, die als Herkunftsprojekt einer Dokumentenressource angegeben werden können",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt"
    }]
  }
}

```
