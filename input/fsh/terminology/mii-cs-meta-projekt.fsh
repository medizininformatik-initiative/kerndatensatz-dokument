// Projects of the Medical Informatics Initiative. Defined in this module for now and meant to move to
// the Meta module (kerndatensatz-meta); it already carries its future canonical there, so that the system
// of stored tags does not change at the move (listed under special-url in sushi-config.yaml).
// Codes: the acronym in upper case, A-Z, 0-9 and hyphen only. Display: the spelling of the MII website.
// Definition: the official project title from the MII website, with the English title as translation
// where the website gives one.
// Source: https://www.medizininformatik-initiative.de/de/use-cases-und-projekte (retrieved 2026-12-09)
CodeSystem: MII_CS_Meta_Projekt
Id: mii-cs-meta-projekt
Title: "MII CS Meta Projekt"
Description: "Projekte der Medizininformatik-Initiative. Enthalten sind die auf der MII-Website unter „Use Cases und Projekte“ geführten konsortienübergreifenden Projekte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte werden bei Bedarf mit einer neuen Version ergänzt. Codes bleiben nach dem Ende eines Projekts gültig. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel."
* insert CS_Header($mii-cs-meta-projekt)


// Klinische Use Cases
* #ACRIBIS "ACRIBiS" "Personalisierte Risikobewertungen für Herz-Kreislauferkrankungen"
* #CALM-QE "CALM-QE" "Asthma und COPD besser diagnostizieren und individuell behandeln"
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
* #PM4ONCO "PM⁴Onco" "Personalized Medicine for Oncology"
  * ^designation.value = "PM4Onco"
* #RISK-PRINCIPE "RISK PRINCIPE" "Risikovorhersage zu spezifischer Infektionsprävention und -kontrolle"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Risk prediction for infection control and treatment in hospitals"
* #SOMNOLINK "Somnolink" "Diagnose, Behandlung und Therapietreue bei obstruktiver Schlafapnoe verbessern"

// Methodenplattformen
* #GEMTEX "GeMTeX" "Medizinische Texte für die Forschung automatisiert erschließen"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Automated indexing of medical texts for research"
* #PRIVATEAIM "PrivateAIM" "Sichere verteilte Auswertung medizinischer Daten"
* #OMI "OMI" "Open Medical Inference"

// Strukturprojekte
* #BASETRACE "baseTraCE" "Basisdienstleistungen für die Aus- und Weiterbildung innerhalb der MII"
  * ^definition.extension.url = "http://hl7.org/fhir/StructureDefinition/translation"
  * ^definition.extension.extension[0].url = "lang"
  * ^definition.extension.extension[0].valueCode = #en
  * ^definition.extension.extension[1].url = "content"
  * ^definition.extension.extension[1].valueString = "Basic services for the training and further education within the MII"
* #DSF "DSF" "Data Sharing Framework Community"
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
* #CARE-ECOHUB "Care:ecoHUB" "Digitaler FortschrittsHub Care:ecoHUB"
* #DECIDE "DECIDE" "Digitaler FortschrittsHub DECIDE"
* #DISTANCE-PRO "DISTANCE:PRO" "Digitaler FortschrittsHub DISTANCE:PRO"
* #LEMEDART "LeMeDaRT" "Digitaler FortschrittsHub LeMeDaRT"
* #MIDIA-HUB "MIDIA-Hub" "Digitaler FortschrittsHub MIDIA-Hub"
* #MIHUB "MiHUB" "Digitaler FortschrittsHub MiHUB"

// Konsortienübergreifende Verbundvorhaben der Aufbauphase
* #CODEX "CODEX" "COVID-19 Data Exchange Platform"
* #ABIDE-MI "ABIDE_MI" "Aligning Biobanking and DIC Efficiently"
* #CORD-MI "CORD-MI" "Collaboration on Rare Diseases"
* #POLAR-MI "POLAR_MI" "POLypharmazie, Arzneimittelwechselwirkungen und Risiken"
