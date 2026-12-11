# MII CS Meta Herkunftsprojekt - MII IG Dokument v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* [**Artefaktübersicht**](artifacts.md)
* **MII CS Meta Herkunftsprojekt**

## CodeSystem: MII CS Meta Herkunftsprojekt 

| | |
| :--- | :--- |
| *Offizielle URL*:https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt | *Version*:2027.0.0-ballot.2 |
| Active Stand: 2026-12-11 | *Maschinenlesbarer Name*:MII_CS_Meta_Herkunftsprojekt |

 
Herkunftsprojekte: Projekte, in deren Rahmen Ressourcen erzeugt oder aufbereitet werden, unabhängig von der fördernden Initiative. Den Erstbestand bilden die konsortienübergreifenden Projekte, wie sie die Website der Medizininformatik-Initiative unter „Use Cases und Projekte“ führte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte, auch anderer Initiativen, werden bei Bedarf mit einer neuen Version ergänzt. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. Ein Code bleibt bestehen, wenn sein Projekt umbenannt wird, in eine neue Förderphase geht oder die Initiative wechselt; frühere und abweichende Kurznamen stehen als Designation. Ein Folgeprojekt, das als eigenes Projekt neben seinem Vorgänger geführt wird, erhält einen eigenen Code. Codes bleiben nach dem Ende eines Projekts gültig. 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mii-cs-meta-herkunftsprojekt",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de",
  "url" : "https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt",
  "version" : "2027.0.0-ballot.2",
  "name" : "MII_CS_Meta_Herkunftsprojekt",
  "title" : "MII CS Meta Herkunftsprojekt",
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
  "description" : "Herkunftsprojekte: Projekte, in deren Rahmen Ressourcen erzeugt oder aufbereitet werden, unabhängig von der fördernden Initiative. Den Erstbestand bilden die konsortienübergreifenden Projekte, wie sie die Website der Medizininformatik-Initiative unter „Use Cases und Projekte“ führte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte, auch anderer Initiativen, werden bei Bedarf mit einer neuen Version ergänzt. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. Ein Code bleibt bestehen, wenn sein Projekt umbenannt wird, in eine neue Förderphase geht oder die Initiative wechselt; frühere und abweichende Kurznamen stehen als Designation. Ein Folgeprojekt, das als eigenes Projekt neben seinem Vorgänger geführt wird, erhält einen eigenen Code. Codes bleiben nach dem Ende eines Projekts gültig.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 30,
  "concept" : [{
    "code" : "ACRIBIS",
    "display" : "ACRIBiS",
    "definition" : "Personalisierte Risikobewertungen für Herz-Kreislauferkrankungen",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Advancing Cardiovascular Risk Identification with Structured Clinical Documentation and Biosignal Derived Phenotypes Synthesis"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "CALM-QE",
    "display" : "CALM-QE",
    "definition" : "Asthma und COPD besser diagnostizieren und individuell behandeln",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "COPD and Asthma: longitudinal and cross-sectoral Real-World data for machine learning application for quality improvement and knowledge acquisition"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "EYEMATICS",
    "display" : "EyeMatics",
    "definition" : "„Behandlung“ von Augenerkrankungen mit interoperabler medizinischer Informatik",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "\"Treatment\" of eye diseases with interoperable medical informatics"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "INTERPOLAR",
    "display" : "INTERPOLAR",
    "definition" : "Medikationsprobleme und Arzneimittelwechselwirkungen verringern",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Reducing medication related problems and drug interactions"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "PCOR-MII",
    "display" : "PCOR-MII",
    "definition" : "Patient-Centered Outcomes Research in der Medizininformatik-Initiative",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Patient-Centered Outcomes Research within the Medical Informatics Initiative (MII)"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "PM4ONCO",
    "display" : "PM⁴Onco",
    "definition" : "Personalized Medicine for Oncology",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Personalized Medicine for Oncology"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "PM4Onco"
    }]
  },
  {
    "code" : "RISK-PRINCIPE",
    "display" : "RISK PRINCIPE",
    "definition" : "Risikovorhersage zu spezifischer Infektionsprävention und -kontrolle",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Risk prediction for infection control and treatment in hospitals"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "SOMNOLINK",
    "display" : "Somnolink",
    "definition" : "Diagnose, Behandlung und Therapietreue bei obstruktiver Schlafapnoe verbessern",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Connected sleep data and decision support along the patient path for better care of Obstructive Sleep Apnea"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "GEMTEX",
    "display" : "GeMTeX",
    "definition" : "Medizinische Texte für die Forschung automatisiert erschließen",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Automated indexing of medical texts for research"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "PRIVATEAIM",
    "display" : "PrivateAIM",
    "definition" : "Sichere verteilte Auswertung medizinischer Daten",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Privacy-Preserving Analytics in Medicine"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "OMI",
    "display" : "OMI",
    "definition" : "Open Medical Inference",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Open Medical Inference"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "BASETRACE",
    "display" : "baseTraCE",
    "definition" : "Basisdienstleistungen für die Aus- und Weiterbildung innerhalb der MII",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Basic services for the training and further education within the MII"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "DSF",
    "display" : "DSF",
    "definition" : "Data Sharing Framework Community",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Data Sharing Framework Community"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "EVA4MII",
    "display" : "EVA4MII",
    "definition" : "Evaluationsforschung auf der Grundlage von Daten aus der klinischen Routineversorgung",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Evaluation research on the basis of data from routine clinical care"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "FDPG-PLUS",
    "display" : "FDPG plus",
    "definition" : "Erweiterung des MII-Forschungsdatenportals für Gesundheit",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Extension of the MII's German Portal for Medical Research Data"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "FIT4TRANSLATION",
    "display" : "fit4translation",
    "definition" : "Kompetenzerweiterung und Unterstützung bei der Entwicklung von medizinischer Software unter dem regulatorischen Rahmen der MDR und IVDR im akademischen Umfeld",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Enhancing expertise and support in the development of medical software under the regulatory framework of the MDR and IVDR in the academic environment"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "MII-NUM",
    "display" : "MII_NUM",
    "definition" : "Kooperation zwischen MII und NUM",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Cooperation between MII and NUM"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "SU-TERMSERV",
    "display" : "SU-TermServ",
    "definition" : "Service Unit 'Terminological Services' für MII und NUM",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Service Unit 'Terminological Services' for MII and NUM"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "TRANSIT",
    "display" : "TRANSIT",
    "definition" : "Entwicklung einer Datenmanagementstelle",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Data Management Unit"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "CAEHR",
    "display" : "CAEHR",
    "definition" : "Digitaler FortschrittsHub CAEHR",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "CArdiovascular diseases – Enhancing Healthcare through cross-sectoral Routine data integration"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "CARE-ECOHUB",
    "display" : "Care:ecoHUB",
    "definition" : "Digitaler FortschrittsHub Care:ecoHUB"
  },
  {
    "code" : "DECIDE",
    "display" : "DECIDE",
    "definition" : "Digitaler FortschrittsHub DECIDE",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Decentralized digital Environment for Consultation, data Integration, Decision-making and patient Empowerment"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "DISTANCE-PRO",
    "display" : "DISTANCE:PRO",
    "definition" : "Digitaler FortschrittsHub DISTANCE:PRO",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Digital Smart Hub for Advanced Connected Care Professional"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "DISTANCE"
    }]
  },
  {
    "code" : "LEMEDART",
    "display" : "LeMeDaRT",
    "definition" : "Digitaler FortschrittsHub LeMeDaRT",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Lean Medical Data: the right data at the right time"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "MIDIA-HUB",
    "display" : "MIDIA-Hub",
    "definition" : "Digitaler FortschrittsHub MIDIA-Hub",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "MIRACUM DIFUTURE Alignment Hub"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "MIHUB",
    "display" : "MiHUB",
    "definition" : "Digitaler FortschrittsHub MiHUB",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Medical Informatics Hub"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MiHUBx"
    }]
  },
  {
    "code" : "CODEX",
    "display" : "CODEX",
    "definition" : "COVID-19 Data Exchange Platform",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "COVID-19 Data Exchange Platform"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "ABIDE-MI",
    "display" : "ABIDE_MI",
    "definition" : "Aligning Biobanking and DIC Efficiently",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Aligning Biobanking and DIC Efficiently"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "CORD-MI",
    "display" : "CORD-MI",
    "definition" : "Collaboration on Rare Diseases",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "Collaboration on Rare Diseases"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  {
    "code" : "POLAR-MI",
    "display" : "POLAR_MI",
    "definition" : "POLypharmazie, Arzneimittelwechselwirkungen und Risiken",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "en"
        },
        {
          "url" : "content",
          "valueString" : "POLypharmacy, Drug interActions, Risks"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "POLAR"
    }]
  }]
}

```
