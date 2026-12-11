# MII LM Dokument - MII IG Dokument v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* [**Artefaktübersicht**](artifacts.md)
* **MII LM Dokument**

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-mii-lm-dokument.csv), [Excel](../StructureDefinition-mii-lm-dokument.xlsx) 

## Logisches Modell: MII LM Dokument 

| | |
| :--- | :--- |
| *Offizielle URL*:https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-lm-dokument | *Version*:2027.0.0-ballot.2 |
| Active Stand: 2026-12-11 | *Maschinenlesbarer Name*:MII_LM_Dokument |

 
MII Logical Model KDS-Modul Dokument 

**Usages:**

* This Logical Model is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/de.medizininformatikinitiative.kerndatensatz.dokument|current/StructureDefinition/StructureDefinition-mii-lm-dokument.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

#### Constraints

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

** Summary **

Mandatory: 0 element(6 nested mandatory elements)

 **Schlüsselelemente-Ansicht** 

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

#### Constraints

 **Snapshot-AnsichtView** 

#### Constraints

** Summary **

Mandatory: 0 element(6 nested mandatory elements)

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 


## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mii-lm-dokument",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-lm-dokument",
  "version" : "2027.0.0-ballot.2",
  "name" : "MII_LM_Dokument",
  "title" : "MII LM Dokument",
  "status" : "active",
  "date" : "2026-12-11T17:50:02+00:00",
  "publisher" : "NUM-DIZ",
  "contact" : [{
    "name" : "NUM-DIZ",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.netzwerk-universitaetsmedizin.de"
    }]
  }],
  "description" : "MII Logical Model KDS-Modul Dokument",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "mii-map-dokument",
    "name" : "MII MAP Dokument",
    "comment" : "MII Mappings KDS-Modul Dokument"
  }],
  "kind" : "logical",
  "abstract" : false,
  "type" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-lm-dokument",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Element",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "mii-lm-dokument",
      "path" : "mii-lm-dokument",
      "short" : "MII LM Dokument",
      "definition" : "MII Logical Model KDS-Modul Dokument"
    },
    {
      "id" : "mii-lm-dokument.Dokument",
      "path" : "mii-lm-dokument.Dokument",
      "short" : "Dokument",
      "definition" : "Klinisches Dokument inkl. Metadaten, Inhalt, Erzeugungskontext und Beziehungen",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Herkunftsprojekt",
      "path" : "mii-lm-dokument.Dokument.Herkunftsprojekt",
      "short" : "Herkunftsprojekt",
      "definition" : "Projekt, in dessen Rahmen die Dokumentenressource erzeugt oder aufbereitet wurde, unabhängig von der fördernden Initiative",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.meta.tag:herkunftsprojekt"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Erweiterung",
      "path" : "mii-lm-dokument.Dokument.Erweiterung",
      "short" : "Erweiterungen des Dokuments",
      "definition" : "Zusätzliche Angaben zum Dokument, die über die Basisressource hinausgehen, z. B. der NLP-Verarbeitungsstatus",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Extension"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.extension"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Masteridentifikator",
      "path" : "mii-lm-dokument.Dokument.Masteridentifikator",
      "short" : "Versionsspezifische Kennung",
      "definition" : "Versionsspezifische eindeutige Kennung, die dem Dokument durch die Dokumentenquelle zugewiesen wurde",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.masterIdentifier"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Businessidentifikator",
      "path" : "mii-lm-dokument.Dokument.Businessidentifikator",
      "short" : "Versionsunabhängige Kennung",
      "definition" : "Andere versionsunabhängige Kennung, die dem Dokument (z.B. durch weitere dokumentenverarbeitende Systeme) zugewiesen wurde",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.identifier"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenreferenzstatus",
      "path" : "mii-lm-dokument.Dokument.Dokumentenreferenzstatus",
      "short" : "Status der Dokumentenreferenz",
      "definition" : "Status dieser Dokumentenreferenz (aktuell, überholt oder irrtümlich eingegeben)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.status"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenstatus",
      "path" : "mii-lm-dokument.Dokument.Dokumentenstatus",
      "short" : "Status des Dokuments",
      "definition" : "Status des zugrunde liegenden Dokuments (vorläufig, final, geändert oder irrtümlich eingegeben)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.docStatus"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumententyp",
      "path" : "mii-lm-dokument.Dokument.Dokumententyp",
      "short" : "Art des Dokuments",
      "definition" : "Art des Dokuments auf das verwiesen wird (z.B. Anamnese und Untersuchung, Entlassungsbericht, Verlaufsbericht)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.type"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenkategorie",
      "path" : "mii-lm-dokument.Dokument.Dokumentenkategorie",
      "short" : "Kategorien des Dokuments",
      "definition" : "Übergeordnete Kategorie des Dokuments auf das verwiesen wird (z.B. Arztberichte oder Arztdokumentation)",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.category"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Patient",
      "path" : "mii-lm-dokument.Dokument.Patient",
      "short" : "Verweis auf Patient",
      "definition" : "Patient auf den sich das verwiesene Dokument bezieht",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.subject"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Beschreibung",
      "path" : "mii-lm-dokument.Dokument.Beschreibung",
      "short" : "Beschreibung des Dokuments",
      "definition" : "Menschenlesbare Beschreibung zum verwiesenen Dokuments",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.description"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Sicherheitsstufe",
      "path" : "mii-lm-dokument.Dokument.Sicherheitsstufe",
      "short" : "Vertraulichkeit des Dokuments",
      "definition" : "Grad der Vertraulichkeit/Sicherheit des verwiesenen Dokuments (z. B. uneingeschränkt, gering, mittel, normal oder eingeschränkt)",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.securityLabel"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen",
      "path" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen",
      "short" : "Beziehungen des Dokuments",
      "definition" : "Beziehungen des verwiesenen Dokuments zu anderen Dokumenten",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.relatesTo"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen.Beziehungstyp",
      "path" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen.Beziehungstyp",
      "short" : "Art der Beziehung",
      "definition" : "Beziehung zu anderen Dokumenten",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.relatesTo.code"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen.Beziehungsreferenz",
      "path" : "mii-lm-dokument.Dokument.Dokumentenbeziehungen.Beziehungsreferenz",
      "short" : "Verweis auf Dokument",
      "definition" : "Ziel der Dokumentenbeziehung",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.relatesTo.target"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang",
      "path" : "mii-lm-dokument.Dokument.Anhang",
      "short" : "Inhalt des Dokuments",
      "definition" : "Inhalt des Dokuments mit relevanten Metadaten zum Anhang: entweder Binärdaten (Base64-kodierte Daten) oder Verweis (URL); genau eines von Daten und DokumentenUrl ist anzugeben",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }],
      "constraint" : [{
        "key" : "mii-iv-dokument-anhang",
        "severity" : "error",
        "human" : "Ein Anhang ist entweder Binärdaten oder Verweis: genau eines von Daten und DokumentenUrl MUSS angegeben sein.",
        "_human" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "en"
            },
            {
              "url" : "content",
              "valueString" : "An attachment is either binary data or a reference: exactly one of Daten and DokumentenUrl SHALL be present."
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "expression" : "$this.Daten.exists() xor $this.DokumentenUrl.exists()",
        "source" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-lm-dokument"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang.Sprache",
      "path" : "mii-lm-dokument.Dokument.Anhang.Sprache",
      "short" : "Verfassungssprache des Inhalts",
      "definition" : "Verwendete Sprache in dem Dokument",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content.attachment.language"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang.Erstellungsdatum",
      "path" : "mii-lm-dokument.Dokument.Anhang.Erstellungsdatum",
      "short" : "Erstellungsdatum des Inhalts",
      "definition" : "Datum der Erstellung des Dokumentes",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content.attachment.creation"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang.Daten",
      "path" : "mii-lm-dokument.Dokument.Anhang.Daten",
      "short" : "Binärdaten zum Inhalt",
      "definition" : "Dokument als Binärdaten (Anhang vom Typ Binärdaten)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "base64Binary"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content:Binaerdaten.attachment.data"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang.DokumentenUrl",
      "path" : "mii-lm-dokument.Dokument.Anhang.DokumentenUrl",
      "short" : "URL zum Inhalt",
      "definition" : "Verweis auf den (lokalen) Ablageort des Dokuments (Anhang vom Typ Verweis)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content:Verweis.attachment.url"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Anhang.Dokumentenformat",
      "path" : "mii-lm-dokument.Dokument.Anhang.Dokumentenformat",
      "short" : "MIME-Typ zum Inhalt",
      "definition" : "MIME-Typ des Dokumenteninhalts",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.content.attachment.contentType"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext",
      "path" : "mii-lm-dokument.Dokument.Kontext",
      "short" : "Erzeugungskontext des Dokuments",
      "definition" : "Klinischer Kontext, in welchem das Dokument erzeugt wurde",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext.Gesundheitseinrichtungskontakt",
      "path" : "mii-lm-dokument.Dokument.Kontext.Gesundheitseinrichtungskontakt",
      "short" : "Verweis auf Kontakt (Modul Fall)",
      "definition" : "Kontakt zur Gesundheitseinrichtung (Einrichtungs-, Abteilungs- oder Versorgungsstellenkontakt des Moduls Fall), der mit dem Dokumenteninhalt assoziiert ist",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Identifier"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context.encounter"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext.Vorgang",
      "path" : "mii-lm-dokument.Dokument.Kontext.Vorgang",
      "short" : "Dokumentierter Vorgang",
      "definition" : "Handlungen oder Prozeduren, die im Kontext dokumentiert wurden",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context.event"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext.Fachgebiet",
      "path" : "mii-lm-dokument.Dokument.Kontext.Fachgebiet",
      "short" : "Klinisches Fachgebiet zum Vorgang",
      "definition" : "Klinisches Fachgebiet, in dem Dokumenteninhalt erstellt wurde",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context.practiceSetting"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext.Dokumentationszeitraum",
      "path" : "mii-lm-dokument.Dokument.Kontext.Dokumentationszeitraum",
      "short" : "Durchführungszeitraum zum Vorgang",
      "definition" : "Zeitraum, in dem die in dem Dokument beschriebene Handlung oder Prozedur durchgeführt wurde",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Period"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context.period"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.Kontext.Einrichtungsart",
      "path" : "mii-lm-dokument.Dokument.Kontext.Einrichtungsart",
      "short" : "Art der Einrichtung zum Vorgang",
      "definition" : "Art der Einrichtung, in der die Handlung oder Prozedur am Patienten erfolgte",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "code"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.context.facilityType"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.NlpProcessingStatus",
      "path" : "mii-lm-dokument.Dokument.NlpProcessingStatus",
      "short" : "NLP-Verarbeitungsstatus",
      "definition" : "Erreichter Verarbeitungsstatus des Dokuments in einer NLP-Pipeline; mehrere Angaben beschreiben zusammen den erreichten Verarbeitungsstand",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.extension:nlp-processing-status"
      }]
    },
    {
      "id" : "mii-lm-dokument.Dokument.NlpProcessingStatus.Status",
      "path" : "mii-lm-dokument.Dokument.NlpProcessingStatus.Status",
      "short" : "Verarbeitungsstatus",
      "definition" : "Erreichter Verarbeitungsstatus aus dem CodeSystem MII CS Dokument NLP Processing Status",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mapping" : [{
        "identity" : "mii-map-dokument",
        "map" : "DocumentReference.extension:nlp-processing-status.value[x]"
      }]
    }]
  }
}

```
