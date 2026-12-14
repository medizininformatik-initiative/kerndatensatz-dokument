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
* status = #draft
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
