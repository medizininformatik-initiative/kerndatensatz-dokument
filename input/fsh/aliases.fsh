// Aliases für Profile des Moduls
Alias: $mii-lm-dokument = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-lm-dokument
Alias: $mii-cps-dokument = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/CapabilityStatement/mii-cps-dokument-capabilitystatement
Alias: $mii-vs-dokument-einrichtungsart = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-einrichtungsart
Alias: $mii-vs-dokument-fachgebiet = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-fachgebiet
Alias: $mii-vs-dokument-sct-dokument-kategorie = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-sct-dokument-kategorie
Alias: $mii-vs-dokument-sct-dokument-typ = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-sct-dokument-typ

// Aliases für Erweiterungen des Moduls
Alias: $mii-ex-dokument-nlp-processing-status = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/StructureDefinition/mii-ex-dokument-nlp-processing-status

// Aliases für Terminologie des Moduls
Alias: $mii-cs-dokument-nlp-processing-status = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/CodeSystem/mii-cs-dokument-nlp-processing-status
Alias: $mii-vs-dokument-nlp-processing-status = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-nlp-processing-status
Alias: $mii-vs-dokument-format-code = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-format-code
Alias: $mii-vs-dokument-herkunftsprojekt = https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/ValueSet/mii-vs-dokument-herkunftsprojekt

// Vorläufig in diesem Modul definiert, Umzug in das Modul Meta vorgesehen: trägt schon die künftige URL
Alias: $mii-cs-meta-herkunftsprojekt = https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt

// Aliases für HL7 FHIR Definitionen
Alias: $cps-exp = http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation
Alias: $shared-cs = http://hl7.org/fhir/StructureDefinition/shareablecodesystem
Alias: $shared-vs = http://hl7.org/fhir/StructureDefinition/shareablevalueset

// DKGEV
Alias: $dkgev-fachabteilungsschluessel = http://fhir.de/CodeSystem/dkgev/Fachabteilungsschluessel

// KDL
Alias: $dvmd-kdl = http://dvmd.de/fhir/CodeSystem/kdl
Alias: $dvmd-kdl-vs = http://dvmd.de/fhir/ValueSet/kdl

// IHE XDS ClassCode
Alias: $ihe-xds-class-code = http://ihe-d.de/CodeSystems/IHEXDSclassCode
Alias: $ihe-xds-class-code-vs = http://ihe-d.de/ValueSets/IHEXDSclassCode

// IHE XDS TypeCode
Alias: $ihe-xds-type-code = http://ihe-d.de/CodeSystems/IHEXDStypeCode
Alias: $ihe-xds-type-code-vs = http://ihe-d.de/ValueSets/IHEXDStypeCode

// IHE XDS EventCode
Alias: $ihe-xds-event-code-vs = http://ihe-d.de/ValueSets/IHEXDSeventCodeList

// IHE XDS FormatCode
Alias: $ihe-formatcode = http://ihe.net/fhir/ihe.formatcode.fhir/CodeSystem/formatcode
Alias: $ihe-formatcode-vs = http://ihe.net/fhir/ihe.formatcode.fhir/ValueSet/formatcode
Alias: $ihe-xds-format-code-vs = http://ihe-d.de/ValueSets/IHEXDSformatCodeDE

// IHE XDS FacilityTypeCode
Alias: $ihe-xds-healthcare-facility-type-code-vs = http://ihe-d.de/ValueSets/IHEXDShealthcareFacilityTypeCode
Alias: $ihe-patient-bezogene-gesundheitsversorgung = http://ihe-d.de/CodeSystems/PatientBezogenenGesundheitsversorgung

// IHE XDS PracticeSettingCode
Alias: $ihe-xds-practice-setting-code-vs = http://ihe-d.de/ValueSets/IHEXDSpracticeSettingCode
Alias: $ihe-aerztliche-fachrichtungen = http://ihe-d.de/CodeSystems/AerztlicheFachrichtungen

// IHE sonstige
Alias: $ihe-fallkontext-bei-dokumentenerstellung = http://ihe-d.de/CodeSystems/FallkontextBeiDokumentenerstellung

// HL7 v2/v3
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $v3-act-code = http://terminology.hl7.org/CodeSystem/v3-ActCode
Alias: $v3-confidentiality = http://terminology.hl7.org/CodeSystem/v3-Confidentiality

// LOINC
Alias: $LNC = http://loinc.org
Alias: $lnc-doc-type-code-vs = http://hl7.org/fhir/ValueSet/c80-doc-typecodes
Alias: $lnc-doc-class-code-vs = http://hl7.org/fhir/ValueSet/document-classcodes

// SNOMED CT
Alias: $SCT = http://snomed.info/sct
// --- appended from mii-kds-module-template v0.13.1 aliases.fsh (per-definition merge; module definitions win) ---
Alias: $sct = http://snomed.info/sct|http://snomed.info/sct/11000274103/version/20261115
Alias: $loinc = http://loinc.org

// ExampleScenario (R4): R5 cross-version extensions that link scenario instances to real example resources
Alias: $exs-instance-content = http://hl7.org/fhir/5.0/StructureDefinition/extension-ExampleScenario.instance.content
