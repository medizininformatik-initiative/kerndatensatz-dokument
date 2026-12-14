// Origin projects: projects in which resources are created or prepared, whichever initiative funds
// them. Defined in this module for now and meant to move to the Meta module (kerndatensatz-meta) after the
// joint KDS release 2027, as agreed with the Taskforce Metadaten; it
// already carries its future canonical there, so that the system of stored tags does not change at the
// move (listed under special-url in sushi-config.yaml).
// Codes: the acronym in upper case, A-Z, 0-9 and hyphen only. A code stays when its project is renamed,
// enters a new funding phase or moves to another initiative (a Digital Hub in its second funding phase is
// the same project: MiHUBx -> MiHUB, DISTANCE -> DISTANCE:PRO). A follow-up project that is listed as a
// project of its own beside its predecessor gets a code of its own (INTERPOLAR after POLAR_MI).
// Display: the current spelling of the project name.
// Designations (use: SNOMED CT 900000000000013009 |Synonym|, no language): other short names under
// which a project was or is listed, such as the name of an earlier funding phase or the spelling of a
// register; the source of each is given in a comment above the concept.
// Definition: the official project title. English text as translation: the English title of the MII
// website, otherwise the official English long name from the MII pages or the project's own pages
// (CALM-QE: only found on a partner organisation's page). Care:ecoHUB has no English name.
// Source of the first content: https://www.medizininformatik-initiative.de/de/use-cases-und-projekte
// (retrieved 2026-12-09)
CodeSystem: MII_CS_Meta_Herkunftsprojekt
Id: mii-cs-meta-herkunftsprojekt
Title: "MII CS Meta Herkunftsprojekt"
Description: "Herkunftsprojekte: Projekte, in deren Rahmen Ressourcen erzeugt oder aufbereitet werden, unabhängig von der fördernden Initiative. Den Erstbestand bilden die konsortienübergreifenden Projekte, wie sie die Website der Medizininformatik-Initiative unter „Use Cases und Projekte“ führte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte, auch anderer Initiativen, werden bei Bedarf mit einer neuen Version ergänzt. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. Ein Code bleibt bestehen, wenn sein Projekt umbenannt wird, in eine neue Förderphase geht oder die Initiative wechselt; frühere und abweichende Kurznamen stehen als Designation. Ein Folgeprojekt, das als eigenes Projekt neben seinem Vorgänger geführt wird, erhält einen eigenen Code. Codes bleiben nach dem Ende eines Projekts gültig."
* insert CS_Header($mii-cs-meta-herkunftsprojekt)


// Klinische Use Cases
* #ACRIBIS "ACRIBiS" "Personalisierte Risikobewertungen für Herz-Kreislauferkrankungen"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Advancing Cardiovascular Risk Identification with Structured Clinical Documentation and Biosignal Derived Phenotypes Synthesis"
* #CALM-QE "CALM-QE" "Asthma und COPD besser diagnostizieren und individuell behandeln"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "COPD and Asthma: longitudinal and cross-sectoral Real-World data for machine learning application for quality improvement and knowledge acquisition"
* #EYEMATICS "EyeMatics" "„Behandlung“ von Augenerkrankungen mit interoperabler medizinischer Informatik"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "\"Treatment\" of eye diseases with interoperable medical informatics"
* #INTERPOLAR "INTERPOLAR" "Medikationsprobleme und Arzneimittelwechselwirkungen verringern"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Reducing medication related problems and drug interactions"
* #PCOR-MII "PCOR-MII" "Patient-Centered Outcomes Research in der Medizininformatik-Initiative"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Patient-Centered Outcomes Research within the Medical Informatics Initiative (MII)"
// Designation PM4Onco: the spelling with a plain 4 on the project website and in the Förderkatalog (FKZ 01ZZ2322A-Y)
// (https://pm4onco.de/, retrieved 2026-12-11)
* #PM4ONCO "PM⁴Onco" "Personalized Medicine for Oncology"
  * ^designation.use = $SCT#900000000000013009 "Synonym"
  * ^designation.value = "PM4Onco"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Personalized Medicine for Oncology"
* #RISK-PRINCIPE "RISK PRINCIPE" "Risikovorhersage zu spezifischer Infektionsprävention und -kontrolle"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Risk prediction for infection control and treatment in hospitals"
* #SOMNOLINK "Somnolink" "Diagnose, Behandlung und Therapietreue bei obstruktiver Schlafapnoe verbessern"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Connected sleep data and decision support along the patient path for better care of Obstructive Sleep Apnea"

// Methodenplattformen
* #GEMTEX "GeMTeX" "Medizinische Texte für die Forschung automatisiert erschließen"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Automated indexing of medical texts for research"
* #PRIVATEAIM "PrivateAIM" "Sichere verteilte Auswertung medizinischer Daten"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Privacy-Preserving Analytics in Medicine"
* #OMI "OMI" "Open Medical Inference"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Open Medical Inference"

// Strukturprojekte
* #BASETRACE "baseTraCE" "Basisdienstleistungen für die Aus- und Weiterbildung innerhalb der MII"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Basic services for the training and further education within the MII"
* #DSF "DSF" "Data Sharing Framework Community"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Data Sharing Framework Community"
* #EVA4MII "EVA4MII" "Evaluationsforschung auf der Grundlage von Daten aus der klinischen Routineversorgung"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Evaluation research on the basis of data from routine clinical care"
* #FDPG-PLUS "FDPG plus" "Erweiterung des MII-Forschungsdatenportals für Gesundheit"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Extension of the MII's German Portal for Medical Research Data"
* #FIT4TRANSLATION "fit4translation" "Kompetenzerweiterung und Unterstützung bei der Entwicklung von medizinischer Software unter dem regulatorischen Rahmen der MDR und IVDR im akademischen Umfeld"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Enhancing expertise and support in the development of medical software under the regulatory framework of the MDR and IVDR in the academic environment"
* #MII-NUM "MII_NUM" "Kooperation zwischen MII und NUM"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Cooperation between MII and NUM"
* #SU-TERMSERV "SU-TermServ" "Service Unit 'Terminological Services' für MII und NUM"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Service Unit 'Terminological Services' for MII and NUM"
* #TRANSIT "TRANSIT" "Entwicklung einer Datenmanagementstelle"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Data Management Unit"

// Digitale FortschrittsHubs Gesundheit
* #CAEHR "CAEHR" "Digitaler FortschrittsHub CAEHR"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "CArdiovascular diseases – Enhancing Healthcare through cross-sectoral Routine data integration"
* #CARE-ECOHUB "Care:ecoHUB" "Digitaler FortschrittsHub Care:ecoHUB"
* #DECIDE "DECIDE" "Digitaler FortschrittsHub DECIDE"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Decentralized digital Environment for Consultation, data Integration, Decision-making and patient Empowerment"
// Designation DISTANCE: the hub in the first funding phase (2021-2025), called the predecessor project by the MII;
// the second funding phase of a hub stays the same project, as for MiHUBx -> MiHUB
// (https://www.medizininformatik-initiative.de/de/digitaler-fortschrittshub-distancepro, retrieved 2026-12-11)
* #DISTANCE-PRO "DISTANCE:PRO" "Digitaler FortschrittsHub DISTANCE:PRO"
  * ^designation.use = $SCT#900000000000013009 "Synonym"
  * ^designation.value = "DISTANCE"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Digital Smart Hub for Advanced Connected Care Professional"
* #LEMEDART "LeMeDaRT" "Digitaler FortschrittsHub LeMeDaRT"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Lean Medical Data: the right data at the right time"
* #MIDIA-HUB "MIDIA-Hub" "Digitaler FortschrittsHub MIDIA-Hub"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "MIRACUM DIFUTURE Alignment Hub"
// Designation MiHUBx: the name of the hub until 2025; renamed MiHUB for the second funding phase from 2026
// (https://www.miracum.org/2025/10/28/start-in-die-neue-foerderphase-mihubx-wird-zu-mihub/, 2025-10-28)
* #MIHUB "MiHUB" "Digitaler FortschrittsHub MiHUB"
  * ^designation.use = $SCT#900000000000013009 "Synonym"
  * ^designation.value = "MiHUBx"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Medical Informatics Hub"

// Konsortienübergreifende Verbundvorhaben der Aufbauphase
* #CODEX "CODEX" "COVID-19 Data Exchange Platform"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "COVID-19 Data Exchange Platform"
* #ABIDE-MI "ABIDE_MI" "Aligning Biobanking and DIC Efficiently"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Aligning Biobanking and DIC Efficiently"
* #CORD-MI "CORD-MI" "Collaboration on Rare Diseases"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Collaboration on Rare Diseases"
// Designation POLAR: the short name the MII uses, e.g. "das POLAR-Folgeprojekt INTERPOLAR"; INTERPOLAR has a code of its own
// (https://www.medizininformatik-initiative.de/de/medikationsprobleme-verringern, 2023-01-26)
* #POLAR-MI "POLAR_MI" "POLypharmazie, Arzneimittelwechselwirkungen und Risiken"
  * ^designation.use = $SCT#900000000000013009 "Synonym"
  * ^designation.value = "POLAR"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "POLypharmacy, Drug interActions, Risks"
