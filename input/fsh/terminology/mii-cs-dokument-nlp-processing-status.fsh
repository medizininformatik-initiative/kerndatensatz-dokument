CodeSystem: MII_CS_Dokument_NLP_Processing_Status
Id: mii-cs-dokument-nlp-processing-status
Title: "MII CS Dokument NLP Processing Status"
Description: "Status der NLP-Verarbeitung des referenzierten Dokuments"
* insert CS_Header($mii-cs-dokument-nlp-processing-status)
* ^hierarchyMeaning = #is-a

* #unprocessed "Original" "Dokument im Original"
  * ^designation.language = #en
  * ^designation.value = "Original document"

* #preprocessed "Vorverarbeitetes Dokument" "Aufbereitung und Bearbeitung von Textinformation zur weiteren Verarbeitung"
  * ^designation.language = #en
  * ^designation.value = "Preprocessed document"
  * #format-change "Formatänderung" "Vorverarbeitung mit Transformation des Formats"
    * ^designation.language = #en
    * ^designation.value = "Format changed"
  * #content-change "Inhaltsänderung" "Vorverarbeitung mit inhaltlicher Änderung, z.B. Headerentfernung"
    * ^designation.language = #en
    * ^designation.value = "Content changed"

* #annotated "Annotiertes Dokument" "Dokument mit Annotationen in Bezug auf deidentifizierende oder semantische Inhalte oder automatisierte Verfahren"
  * ^designation.language = #en
  * ^designation.value = "Annotated document"
  * #preanno "Vorannotiertes Dokument" "Maschinelle Vorannotation"
    * ^designation.language = #en
    * ^designation.value = "Pre-annotated document"
  * #deid "Deidentifiziertes Dokument" "Annotationen zum Zwecke einer Deidentifizierung"
    * ^designation.language = #en
    * ^designation.value = "De-identified document"
  * #semantic "Semantisch annotiertes Dokument" "Semantische Annotationen"
    * ^designation.language = #en
    * ^designation.value = "Semantically annotated document"

* #surrogated "Surrogiertes Dokument" "Ausgewählte Informationen des Dokuments wurden mit neuen Informationen ersetzt. In aller Regel im Zuge einer Pseudonymisierung. Zuvor annotierte Personal Identifier Konzepte werden beispielsweise durch fiktive Konzepte ersetzt."
  * ^designation.language = #en
  * ^designation.value = "Surrogated document"

// English translations: description and concept definitions (the English displays are
// the designations above).
// Up to 2027.0.0-rc.1 they came from the English .po catalogue
// CodeSystem-mii-cs-dokument-nlp-processing-status.po; with English as the default
// language they have to be translation extensions in the FSH. Keep them in step with the German texts above.
* insert Translation(^description, en, Status of the NLP processing of the referenced document)
* insert Translation(#unprocessed ^definition, en, Document in its original form)
* insert Translation(#preprocessed ^definition, en, Preparation and editing of textual information for further processing)
* insert Translation(#preprocessed #format-change ^definition, en, Preprocessing with a transformation of the format)
* insert Translation(#preprocessed #content-change ^definition, en, Preprocessing with a change of content\, e.g. removal of the document header)
* insert Translation(#annotated ^definition, en, Document with annotations relating to de-identifying or semantic content or to automated procedures)
* insert Translation(#annotated #preanno ^definition, en, Machine pre-annotation)
* insert Translation(#annotated #deid ^definition, en, Annotations for the purpose of de-identification)
* insert Translation(#annotated #semantic ^definition, en, Semantic annotations)
* insert Translation(#surrogated ^definition, en, Selected information in the document has been replaced with new information. As a rule this happens in the course of pseudonymisation. Previously annotated personal identifier concepts are replaced\, for example\, by fictitious concepts.)
