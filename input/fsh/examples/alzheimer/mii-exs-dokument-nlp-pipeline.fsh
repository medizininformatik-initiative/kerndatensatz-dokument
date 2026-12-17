// ExampleScenario of the NLP pipeline "Amanda Alzheimer" — the four DocumentReference
// stages and their context resources as a first-class rendered artifact (actors,
// process steps, instance table, sequence diagram). R4 ExampleScenario; the
// instances link the real example resources through the R5 cross-version
// extension ExampleScenario.instance.content (rendered as links by the publisher).
Instance: NlpPipelineAmandaAlzheimer
InstanceOf: ExampleScenario
Title: "NLP-Pipeline „Amanda Alzheimer“"
Description: "Beispielszenario: Verarbeitung eines synthetischen ärztlichen Verlegungsberichts durch eine NLP-Pipeline — Ingestion, Preprocessing, De-Identification und Annotation — mit den Dokumentreferenzen jedes Verarbeitungsschritts und ihren NLP-Verarbeitungsstatus."
Usage: #definition
* insert Version
* insert SP_Publisher
* status = #active
* name = "NlpPipelineAmandaAlzheimer"
* purpose = "Zeigt, wie das Dokument-Profil und die Extension MII_EX_Dokument_NLP_Processing_Status die Ergebnisdokumente einer NLP-Verarbeitungskette und ihre Beziehungen (relatesTo: transforms, appends) abbilden."
// actors — the repository stores results only; the pipeline and the human reviewers do the work
* actor[+]
  * actorId = "source"
  * type = #entity
  * name = "Dokumentenquelle"
  * description = "System oder Bestand, aus dem die zu verarbeitenden Dokumente stammen — im Beispiel der synthetische Korpus GraSCCo (Graz Synthetic Clinical text Corpus, DOI 10.5281/zenodo.6539130), aus dem der Verlegungsbericht `Amanda_Alzheimer.docx` stammt; in der Praxis etwa ein Dokumentenarchiv oder Dokumentenmanagementsystem, ein Krankenhausinformationssystem, eine Forschungsdatenbank oder ein Dateispeicher."
* actor[+]
  * actorId = "nlp"
  * type = #entity
  * name = "NLP-Pipeline / Annotationsframework"
  * description = "Werkzeugkette, die die Verarbeitungsschritte teil- oder vollautomatisch ausführt — Klartext-Extraktion, automatische Vorannotation identifizierender Angaben, Ersetzung durch typkonforme Surrogate, semantische Annotation (z. B. Annotationsplattform INCEpTION mit vorgeschalteter NLP-Komponente, vgl. die De-Identifikations-Pipeline des GeMTeX-Projekts) — und für jedes Ergebnisdokument eine Dokumentreferenz erzeugt."
* actor[+]
  * actorId = "annotators"
  * type = #person
  * name = "Annotierende"
  * description = "Fachpersonen, die die automatische Vorannotation prüfen und korrigieren (Kuratierung der De-Identifikation) und die semantische Annotation im Annotationsframework vornehmen."
* actor[+]
  * actorId = "repo"
  * type = #entity
  * name = "Dokumentenrepository (FHIR)"
  * description = "FHIR-Server, der die Dokumentreferenzen aller Verarbeitungsstufen mit ihren NLP-Verarbeitungsstatus und `relatesTo`-Verknüpfungen ablegt. Das Repository führt keine Transformation aus; es dokumentiert die Ergebnisse der Pipeline."
// instances — the eight Amanda-Alzheimer example resources, each linked through the
// R5 cross-version extension ExampleScenario.instance.content. The publisher renders
// them as the instance table and anchors every entry, which is what the sequence
// diagram's payload links point at. Every description states the resource's own values.
* instance[+]
  * resourceId = "AmandaAlzheimerOriginalDokument"
  * resourceType = #DocumentReference
  * name = "Originaldokument (Amanda_Alzheimer.docx)"
  * description = "Ausgangspunkt der Kette: `Amanda_Alzheimer.docx` (`application/vnd.openxmlformats-officedocument.wordprocessingml.document`, `attachment.creation` 2028-02-06). NLP-Verarbeitungsstatus `unprocessed`; kein `relatesTo`. Verweist auf die Patientin (`subject`) und den Einrichtungskontakt (`context.encounter`)."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerOriginalDokument)
* instance[+]
  * resourceId = "AmandaAlzheimerKlartextDokument"
  * resourceType = #DocumentReference
  * name = "Klartext-Dokument (Amanda_Alzheimer.txt)"
  * description = "Ergebnis der Klartext-Extraktion: `Amanda_Alzheimer.txt` (`text/plain`, `attachment.creation` 2028-02-06). Status `preprocessed`, `format-change`; `relatesTo.transforms` → Originaldokument. Verweist weiterhin auf die Patientin und den Einrichtungskontakt."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerKlartextDokument)
* instance[+]
  * resourceId = "AmandaAlzheimerDeIdentifiziertesDokument"
  * resourceType = #DocumentReference
  * name = "De-identifiziertes Dokument (De-ID.txt)"
  * description = "Ergebnis der De-Identifikation: `De-ID.txt` (`text/plain`). Status `preprocessed`, `format-change`, `surrogated`; `relatesTo.transforms` → Klartext-Dokument. Ohne `subject` und ohne `context.encounter` — die identifizierenden Angaben sind durch Surrogate ersetzt, das Ergebnisdokument ist keinem Patientenkontext mehr zugeordnet."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerDeIdentifiziertesDokument)
* instance[+]
  * resourceId = "AmandaAlzheimerAnnotiertesDokument"
  * resourceType = #DocumentReference
  * name = "Annotiertes Dokument (Annotat.zip)"
  * description = "Ergebnis der semantischen Annotation: `Annotat.zip` (`application/zip`). Status `annotated`, `semantic`, `surrogated`, `preprocessed`, `format-change`; `relatesTo.appends` → de-identifiziertes Dokument, da die Annotationen das Dokument ergänzen und nicht ersetzen. Ebenfalls ohne `subject` und `context.encounter`."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerAnnotiertesDokument)
* instance[+]
  * resourceId = "AmandaAlzheimer"
  * resourceType = #Patient
  * name = "Patientin Amanda Alzheimer"
  * description = "Synthetische Patientin; `subject` des Original- und des Klartext-Dokuments sowie der drei Kontakte. Ab der De-Identifikation verweist keine Dokumentreferenz mehr auf sie."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimer)
* instance[+]
  * resourceId = "AmandaAlzheimerEinrichtungskontakt"
  * resourceType = #Encounter
  * name = "Einrichtungskontakt"
  * description = "`context.encounter` des Original- und des Klartext-Dokuments und oberster Kontakt der Kontakthierarchie (ohne `partOf`)."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerEinrichtungskontakt)
* instance[+]
  * resourceId = "AmandaAlzheimerAbteilungskontakt"
  * resourceType = #Encounter
  * name = "Abteilungskontakt"
  * description = "Mittlere Ebene der Kontakthierarchie (`partOf` → Einrichtungskontakt); von keiner Dokumentreferenz unmittelbar referenziert."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerAbteilungskontakt)
* instance[+]
  * resourceId = "AmandaAlzheimerVersorgungsstellenKontakt"
  * resourceType = #Encounter
  * name = "Versorgungsstellenkontakt"
  * description = "Unterste Ebene der Kontakthierarchie (`partOf` → Abteilungskontakt); von keiner Dokumentreferenz unmittelbar referenziert."
  * extension[$exs-instance-content].valueReference = Reference(AmandaAlzheimerVersorgungsstellenKontakt)
// process — transformations happen in the pipeline (with human review); each result is then documented in the repository
// Every operation carries a request payload: the transformation steps name the document they
// consume, the filing steps the document reference they store. The publisher's ExampleScenario
// renderer (org.hl7.fhir.r5 ExampleScenarioRenderer.toPlantUml) writes the PlantUML line break
// only after a request/response payload, so a step without one is glued onto the next line —
// two steps in one arrow label, a literal "nlp -> repo:" in the diagram and a width beyond the page.
* process[+]
  * title = "NLP-Verarbeitung eines Verlegungsberichts"
  * description = "Vier Verarbeitungsschritte der NLP-Pipeline (teil- oder vollautomatisch, mit Prüfung durch Annotierende); die FHIR-DocumentReference-Ressourcen dokumentieren nur die Ergebnisse dieser Schritte, kumulieren den NLP-Verarbeitungsstatus und verknüpfen die Ergebnisdokumente über `relatesTo`. Das Dokumentenrepository transformiert nichts — es speichert die Dokumentreferenzen."
  * preConditions = "Der Verlegungsbericht `Amanda_Alzheimer.docx` liegt in der Dokumentenquelle vor; Patientin und Einrichtungskontakt sind als FHIR-Ressourcen vorhanden."
  * postConditions = "Vier Dokumentreferenzen (Original, Klartext, de-identifiziert, annotiert) mit `relatesTo`-Kette und NLP-Verarbeitungsstatus liegen im Repository; die Ergebnisdokumente selbst liegen als Anhang oder Verweis in der jeweiligen Dokumentreferenz."
  * step[+].operation
    * number = "1"
    * type = "Ingestion"
    * name = "Originaldokument übernehmen"
    * initiator = "source"
    * receiver = "nlp"
    * description = "Die Pipeline übernimmt das Originaldokument `Amanda_Alzheimer.docx` aus der Dokumentenquelle."
    * request.resourceId = "AmandaAlzheimerOriginalDokument"
  * step[+].operation
    * number = "2"
    * type = "Dokumentreferenz ablegen"
    * name = "Original dokumentieren"
    * initiator = "nlp"
    * receiver = "repo"
    * description = "Dokumentreferenz auf das Original mit NLP-Verarbeitungsstatus `unprocessed`."
    * request.resourceId = "AmandaAlzheimerOriginalDokument"
  * step[+].operation
    * number = "3"
    * type = "Preprocessing"
    * name = "Klartext-Extraktion"
    * initiator = "nlp"
    * receiver = "nlp"
    * description = "Automatische Umwandlung in Klartext (`Amanda_Alzheimer.txt`)."
    * request.resourceId = "AmandaAlzheimerOriginalDokument"
  * step[+].operation
    * number = "4"
    * type = "Dokumentreferenz ablegen"
    * name = "Klartext dokumentieren"
    * initiator = "nlp"
    * receiver = "repo"
    * description = "Dokumentreferenz mit Status `preprocessed, format-change`, `relatesTo.transforms` → Original."
    * request.resourceId = "AmandaAlzheimerKlartextDokument"
  * step[+].operation
    * number = "5"
    * type = "De-Identification"
    * name = "De-Identifikation mit Prüfung"
    * initiator = "nlp"
    * receiver = "annotators"
    * description = "Automatische Vorannotation identifizierender Angaben, manuelle Kuratierung durch die Annotierenden, danach automatische Ersetzung durch typkonforme Surrogate (`De-ID.txt`)."
    * request.resourceId = "AmandaAlzheimerKlartextDokument"
  * step[+].operation
    * number = "6"
    * type = "Dokumentreferenz ablegen"
    * name = "De-identifiziertes Dokument dokumentieren"
    * initiator = "nlp"
    * receiver = "repo"
    * description = "Dokumentreferenz mit Status `preprocessed, format-change, surrogated`, `relatesTo.transforms` → Klartext-Dokument."
    * request.resourceId = "AmandaAlzheimerDeIdentifiziertesDokument"
  * step[+].operation
    * number = "7"
    * type = "Annotation"
    * name = "Semantische Annotation"
    * initiator = "annotators"
    * receiver = "nlp"
    * description = "Semantische Annotation der klinischen Inhalte im Annotationsframework durch die Annotierenden; die Ergebnisdateien werden als `Annotat.zip` zusammengefasst."
    * request.resourceId = "AmandaAlzheimerDeIdentifiziertesDokument"
  * step[+].operation
    * number = "8"
    * type = "Dokumentreferenz ablegen"
    * name = "Annotiertes Dokument dokumentieren"
    * initiator = "nlp"
    * receiver = "repo"
    * description = "Dokumentreferenz mit Status `annotated, semantic, surrogated, preprocessed, format-change`, `relatesTo.appends` → de-identifiziertes Dokument."
    * request.resourceId = "AmandaAlzheimerAnnotiertesDokument"

// English translations: names, descriptions and process texts.
// In 2027.0.0-rc.1 they came from the English .po catalogue
// ExampleScenario-NlpPipelineAmandaAlzheimer.po; with English as the default
// language they have to be translation extensions in the FSH.
// Keep them in step with the German texts above.
* insert Translation(purpose, en, Shows how the Dokument profile and the MII_EX_Dokument_NLP_Processing_Status extension represent the result documents of an NLP processing chain and their relationships (relatesTo: transforms\, appends\).)
* insert Translation(actor[0].name, en, Document source)
* insert Translation(actor[0].description, en, System or collection from which the documents to be processed originate — in this example the synthetic corpus GraSCCo (Graz Synthetic Clinical text Corpus\, DOI 10.5281/zenodo.6539130\)\, the source of the transfer report `Amanda_Alzheimer.docx`; in practice a document archive or document management system\, a hospital information system\, a research database or a file store.)
* insert Translation(actor[1].name, en, NLP pipeline / annotation framework)
* insert Translation(actor[1].description, en, Tool chain that carries out the processing steps semi- or fully automatically — plain-text extraction\, automatic pre-annotation of identifying items\, replacement by type-conformant surrogates\, semantic annotation (for example the INCEpTION annotation platform with an upstream NLP component\, compare the de-identification pipeline of the GeMTeX project\) — and creates a document reference for every result document.)
* insert Translation(actor[2].name, en, Annotators)
* insert Translation(actor[2].description, en, Specialists who review and correct the automatic pre-annotation (curation of the de-identification\) and carry out the semantic annotation in the annotation framework.)
* insert Translation(actor[3].name, en, Document repository (FHIR\))
* insert Translation(actor[3].description, en, FHIR server that stores the document references of every processing stage with their NLP processing status and `relatesTo` links. The repository performs no transformation; it documents the results of the pipeline.)
* insert Translation(instance[0].name, en, Original document (Amanda_Alzheimer.docx\))
* insert Translation(instance[0].description, en, Starting point of the chain: `Amanda_Alzheimer.docx` (`application/vnd.openxmlformats-officedocument.wordprocessingml.document`\, `attachment.creation` 2028-02-06\). NLP processing status `unprocessed`; no `relatesTo`. References the patient (`subject`\) and the facility encounter (`context.encounter`\).)
* insert Translation(instance[1].name, en, Plain-text document (Amanda_Alzheimer.txt\))
* insert Translation(instance[1].description, en, Result of the plain-text extraction: `Amanda_Alzheimer.txt` (`text/plain`\, `attachment.creation` 2028-02-06\). Status `preprocessed`\, `format-change`; `relatesTo.transforms` → original document. Still references the patient and the facility encounter.)
* insert Translation(instance[2].name, en, De-identified document (De-ID.txt\))
* insert Translation(instance[2].description, en, Result of the de-identification: `De-ID.txt` (`text/plain`\). Status `preprocessed`\, `format-change`\, `surrogated`; `relatesTo.transforms` → plain-text document. Without `subject` and without `context.encounter` — the identifying items have been replaced by surrogates\, so the result document is no longer tied to a patient context.)
* insert Translation(instance[3].name, en, Annotated document (Annotat.zip\))
* insert Translation(instance[3].description, en, Result of the semantic annotation: `Annotat.zip` (`application/zip`\). Status `annotated`\, `semantic`\, `surrogated`\, `preprocessed`\, `format-change`; `relatesTo.appends` → de-identified document\, because the annotations supplement the document rather than replace it. Likewise without `subject` and `context.encounter`.)
* insert Translation(instance[4].name, en, Patient Amanda Alzheimer)
* insert Translation(instance[4].description, en, Synthetic patient; `subject` of the original and the plain-text document and of the three encounters. From the de-identification onwards no document reference refers to her.)
* insert Translation(instance[5].name, en, Facility encounter)
* insert Translation(instance[5].description, en, `context.encounter` of the original and the plain-text document\, and the topmost encounter of the encounter hierarchy (no `partOf`\).)
* insert Translation(instance[6].name, en, Department encounter)
* insert Translation(instance[6].description, en, Middle level of the encounter hierarchy (`partOf` → facility encounter\); not referenced directly by any document reference.)
* insert Translation(instance[7].name, en, Care-unit encounter)
* insert Translation(instance[7].description, en, Lowest level of the encounter hierarchy (`partOf` → department encounter\); not referenced directly by any document reference.)
* insert Translation(process[0].title, en, NLP processing of a transfer report)
* insert Translation(process[0].description, en, Four processing steps of the NLP pipeline (semi- or fully automatic\, reviewed by annotators\); the FHIR DocumentReference resources only document the results of these steps\, accumulate the NLP processing status and link the result documents through `relatesTo`. The document repository transforms nothing — it stores the document references.)
* insert Translation(process[0].preConditions, en, The transfer report `Amanda_Alzheimer.docx` is present in the document source; the patient and the facility encounter exist as FHIR resources.)
* insert Translation(process[0].postConditions, en, Four document references (original\, plain text\, de-identified\, annotated\) with their `relatesTo` chain and NLP processing status are held in the repository; the result documents themselves are carried as an attachment or a reference in the respective document reference.)
* insert Translation(process[0].step[0].operation.name, en, Take in the original document)
* insert Translation(process[0].step[0].operation.description, en, The pipeline takes the original document `Amanda_Alzheimer.docx` from the document source.)
* insert Translation(process[0].step[1].operation.name, en, Document the original)
* insert Translation(process[0].step[1].operation.description, en, Document reference to the original with NLP processing status `unprocessed`.)
* insert Translation(process[0].step[2].operation.name, en, Plain-text extraction)
* insert Translation(process[0].step[2].operation.description, en, Automatic conversion to plain text (`Amanda_Alzheimer.txt`\).)
* insert Translation(process[0].step[3].operation.name, en, Document the plain text)
* insert Translation(process[0].step[3].operation.description, en, Document reference with status `preprocessed\, format-change`\, `relatesTo.transforms` → original.)
* insert Translation(process[0].step[4].operation.name, en, De-identification with review)
* insert Translation(process[0].step[4].operation.description, en, Automatic pre-annotation of identifying items\, manual curation by the annotators\, then automatic replacement by type-conformant surrogates (`De-ID.txt`\).)
* insert Translation(process[0].step[5].operation.name, en, Document the de-identified document)
* insert Translation(process[0].step[5].operation.description, en, Document reference with status `preprocessed\, format-change\, surrogated`\, `relatesTo.transforms` → plain-text document.)
* insert Translation(process[0].step[6].operation.name, en, Semantic annotation)
* insert Translation(process[0].step[6].operation.description, en, Semantic annotation of the clinical content in the annotation framework by the annotators; the result files are bundled as `Annotat.zip`.)
* insert Translation(process[0].step[7].operation.name, en, Document the annotated document)
* insert Translation(process[0].step[7].operation.description, en, Document reference with status `annotated\, semantic\, surrogated\, preprocessed\, format-change`\, `relatesTo.appends` → de-identified document.)
