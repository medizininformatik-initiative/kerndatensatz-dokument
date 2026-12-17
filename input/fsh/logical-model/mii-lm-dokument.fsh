Logical: MII_LM_Dokument
Parent: Element
Id: mii-lm-dokument
Title: "MII LM Dokument"
Description: "MII Logical Model KDS-Modul Dokument"
* insert LM_Header($mii-lm-dokument)
* Dokument                              1..1    BackboneElement     "Dokument"                          "Klinisches Dokument inkl. Metadaten, Inhalt, Erzeugungskontext und Beziehungen"
  * Herkunftsprojekt                    0..*    code                "Herkunftsprojekt"                  "Projekt, in dessen Rahmen die Dokumentenressource erzeugt oder aufbereitet wurde, unabhängig von der fördernden Initiative"
  * Erweiterung                         0..*    Extension           "Erweiterungen des Dokuments"       "Zusätzliche Angaben zum Dokument, die über die Basisressource hinausgehen, z. B. der NLP-Verarbeitungsstatus"
  * Masteridentifikator                 0..1    Identifier          "Versionsspezifische Kennung"       "Versionsspezifische eindeutige Kennung, die dem Dokument durch die Dokumentenquelle zugewiesen wurde"
  * Businessidentifikator               0..1    Identifier          "Versionsunabhängige Kennung"       "Andere versionsunabhängige Kennung, die dem Dokument (z.B. durch weitere dokumentenverarbeitende Systeme) zugewiesen wurde"
  * Dokumentenreferenzstatus            1..1    code                "Status der Dokumentenreferenz"     "Status dieser Dokumentenreferenz (aktuell, überholt oder irrtümlich eingegeben)"
  * Dokumentenstatus                    0..1    code                "Status des Dokuments"              "Status des zugrunde liegenden Dokuments (vorläufig, final, geändert oder irrtümlich eingegeben)"
  * Dokumententyp                       0..1    code                "Art des Dokuments"                 "Art des Dokuments auf das verwiesen wird (z.B. Anamnese und Untersuchung, Entlassungsbericht, Verlaufsbericht)"
  * Dokumentenkategorie                 0..*    code                "Kategorien des Dokuments"          "Übergeordnete Kategorie des Dokuments auf das verwiesen wird (z.B. Arztberichte oder Arztdokumentation)"
  * Patient                             0..1    Identifier          "Verweis auf Patient"               "Patient auf den sich das verwiesene Dokument bezieht"
  * Beschreibung                        0..1    string              "Beschreibung des Dokuments"        "Menschenlesbare Beschreibung zum verwiesenen Dokuments"
  * Sicherheitsstufe                    0..*    code                "Vertraulichkeit des Dokuments"     "Grad der Vertraulichkeit/Sicherheit des verwiesenen Dokuments (z. B. uneingeschränkt, gering, mittel, normal oder eingeschränkt)"
  * Dokumentenbeziehungen               0..*    BackboneElement     "Beziehungen des Dokuments"         "Beziehungen des verwiesenen Dokuments zu anderen Dokumenten"
    * Beziehungstyp                     1..1    code                "Art der Beziehung"                 "Beziehung zu anderen Dokumenten"
    * Beziehungsreferenz                1..1    Identifier          "Verweis auf Dokument"              "Ziel der Dokumentenbeziehung"
  * Anhang                              1..*    BackboneElement     "Inhalt des Dokuments"              "Inhalt des Dokuments mit relevanten Metadaten zum Anhang: entweder Binärdaten (Base64-kodierte Daten) oder Verweis (URL); genau eines von Daten und DokumentenUrl ist anzugeben"
    * Sprache                           0..1    code                "Verfassungssprache des Inhalts"    "Verwendete Sprache in dem Dokument"
    * Erstellungsdatum                  0..1    dateTime            "Erstellungsdatum des Inhalts"      "Datum der Erstellung des Dokumentes"
    * Daten                             0..1    base64Binary        "Binärdaten zum Inhalt"             "Dokument als Binärdaten (Anhang vom Typ Binärdaten)"
    * DokumentenUrl                     0..1    string              "URL zum Inhalt"                    "Verweis auf den (lokalen) Ablageort des Dokuments (Anhang vom Typ Verweis)"
    * Dokumentenformat                  0..1    code                "MIME-Typ zum Inhalt"               "MIME-Typ des Dokumenteninhalts"
  * Kontext                             0..1    BackboneElement     "Erzeugungskontext des Dokuments"   "Klinischer Kontext, in welchem das Dokument erzeugt wurde"
    * Gesundheitseinrichtungskontakt    0..*    Identifier          "Verweis auf Kontakt (Modul Fall)"  "Kontakt zur Gesundheitseinrichtung (Einrichtungs-, Abteilungs- oder Versorgungsstellenkontakt des Moduls Fall), der mit dem Dokumenteninhalt assoziiert ist"
    * Vorgang                           0..*    code                "Dokumentierter Vorgang"            "Handlungen oder Prozeduren, die im Kontext dokumentiert wurden"
    * Fachgebiet                        0..1    code                "Klinisches Fachgebiet zum Vorgang" "Klinisches Fachgebiet, in dem Dokumenteninhalt erstellt wurde"
    * Dokumentationszeitraum            0..1    Period              "Durchführungszeitraum zum Vorgang" "Zeitraum, in dem die in dem Dokument beschriebene Handlung oder Prozedur durchgeführt wurde"
    * Einrichtungsart                   0..1    code                "Art der Einrichtung zum Vorgang"   "Art der Einrichtung, in der die Handlung oder Prozedur am Patienten erfolgte"
  * NlpProcessingStatus                 0..*    BackboneElement     "NLP-Verarbeitungsstatus"           "Erreichter Verarbeitungsstatus des Dokuments in einer NLP-Pipeline; mehrere Angaben beschreiben zusammen den erreichten Verarbeitungsstand"
    * Status                            1..1    CodeableConcept     "Verarbeitungsstatus"               "Erreichter Verarbeitungsstatus aus dem CodeSystem MII CS Dokument NLP Processing Status"

// Information model: Anhang is abstract; each Anhang is either Binärdaten (Daten 1..1) or
// Verweis (DokumentenUrl 1..1).
* Dokument.Anhang obeys mii-iv-dokument-anhang

// English translations: element short/definition.
// In 2027.0.0-rc.1 they came from the English .po catalogue
// StructureDefinition-mii-lm-dokument.po; with English as the default
// language they have to be translation extensions in the FSH.
// Keep them in step with the German texts above.
// The comment of the mapping MII_MAP_Dokument stays German: a caret rule on ^mapping
// cannot reach the entry the Mapping definition adds, and the artifact page does not
// render it (its Mappings tab stays empty, see input/pagecontent/logical-models.md).
* insert Translation(. ^definition, en, MII logical model for the KDS module Dokument)
* insert Translation(Dokument ^definition, en, Clinical document including metadata\, content\, creation context and relationships)
* insert Translation(Dokument.Herkunftsprojekt ^short, en, Origin project)
* insert Translation(Dokument.Herkunftsprojekt ^definition, en, Project in which the document resource was created or prepared\, regardless of the funding initiative)
* insert Translation(Dokument.Erweiterung ^short, en, Extensions of the document)
* insert Translation(Dokument.Erweiterung ^definition, en, Additional information on the document beyond the base resource\, e.g. the NLP processing status)
* insert Translation(Dokument.Masteridentifikator ^short, en, Version-specific identifier)
* insert Translation(Dokument.Masteridentifikator ^definition, en, Version-specific unique identifier assigned to the document by the document source)
* insert Translation(Dokument.Businessidentifikator ^short, en, Version-independent identifier)
* insert Translation(Dokument.Businessidentifikator ^definition, en, Other version-independent identifier assigned to the document (e.g. by further document-processing systems\))
* insert Translation(Dokument.Dokumentenreferenzstatus ^short, en, Status of the document reference)
* insert Translation(Dokument.Dokumentenreferenzstatus ^definition, en, Status of this document reference (current\, superseded\, or entered in error\))
* insert Translation(Dokument.Dokumentenstatus ^short, en, Status of the document)
* insert Translation(Dokument.Dokumentenstatus ^definition, en, Status of the underlying document (preliminary\, final\, amended\, or entered in error\))
* insert Translation(Dokument.Dokumententyp ^short, en, Type of document)
* insert Translation(Dokument.Dokumententyp ^definition, en, Type of the referenced document (e.g. history and examination\, discharge summary\, progress report\))
* insert Translation(Dokument.Dokumentenkategorie ^short, en, Categories of the document)
* insert Translation(Dokument.Dokumentenkategorie ^definition, en, Higher-level category of the referenced document (e.g. physician reports or physician documentation\))
* insert Translation(Dokument.Patient ^short, en, Reference to patient)
* insert Translation(Dokument.Patient ^definition, en, Patient to whom the referenced document relates)
* insert Translation(Dokument.Beschreibung ^short, en, Description of the document)
* insert Translation(Dokument.Beschreibung ^definition, en, Human-readable description of the referenced document)
* insert Translation(Dokument.Sicherheitsstufe ^short, en, Confidentiality of the document)
* insert Translation(Dokument.Sicherheitsstufe ^definition, en, Degree of confidentiality/security of the referenced document (e.g. unrestricted\, low\, moderate\, normal\, or restricted\))
* insert Translation(Dokument.Dokumentenbeziehungen ^short, en, Relationships of the document)
* insert Translation(Dokument.Dokumentenbeziehungen ^definition, en, Relationships of the referenced document to other documents)
* insert Translation(Dokument.Dokumentenbeziehungen.Beziehungstyp ^short, en, Type of the relationship)
* insert Translation(Dokument.Dokumentenbeziehungen.Beziehungstyp ^definition, en, Relationship to other documents)
* insert Translation(Dokument.Dokumentenbeziehungen.Beziehungsreferenz ^short, en, Reference to document)
* insert Translation(Dokument.Dokumentenbeziehungen.Beziehungsreferenz ^definition, en, Target of the document relationship)
* insert Translation(Dokument.Anhang ^short, en, Content of the document)
* insert Translation(Dokument.Anhang ^definition, en, Content of the document with relevant metadata for the attachment: either binary data (base64-encoded data\) or a reference (URL\); exactly one of Daten and DokumentenUrl must be given)
* insert Translation(Dokument.Anhang.Sprache ^short, en, Language the content was written in)
* insert Translation(Dokument.Anhang.Sprache ^definition, en, Language used in the document)
* insert Translation(Dokument.Anhang.Erstellungsdatum ^short, en, Creation date of the content)
* insert Translation(Dokument.Anhang.Erstellungsdatum ^definition, en, Date the document was created)
* insert Translation(Dokument.Anhang.Daten ^short, en, Binary data of the content)
* insert Translation(Dokument.Anhang.Daten ^definition, en, Document as binary data (attachment of type binary data\))
* insert Translation(Dokument.Anhang.DokumentenUrl ^short, en, URL of the content)
* insert Translation(Dokument.Anhang.DokumentenUrl ^definition, en, Reference to the (local\) storage location of the document (attachment of type reference\))
* insert Translation(Dokument.Anhang.Dokumentenformat ^short, en, MIME type of the content)
* insert Translation(Dokument.Anhang.Dokumentenformat ^definition, en, MIME type of the document content)
* insert Translation(Dokument.Kontext ^short, en, Creation context of the document)
* insert Translation(Dokument.Kontext ^definition, en, Clinical context in which the document was created)
* insert Translation(Dokument.Kontext.Gesundheitseinrichtungskontakt ^short, en, Reference to encounter (Fall module\))
* insert Translation(Dokument.Kontext.Gesundheitseinrichtungskontakt ^definition, en, Encounter with the healthcare facility (facility\, department or care-unit encounter of the Fall module\) associated with the document content)
* insert Translation(Dokument.Kontext.Vorgang ^short, en, Documented activity)
* insert Translation(Dokument.Kontext.Vorgang ^definition, en, Acts or procedures documented in the context)
* insert Translation(Dokument.Kontext.Fachgebiet ^short, en, Clinical specialty of the activity)
* insert Translation(Dokument.Kontext.Fachgebiet ^definition, en, Clinical specialty in which the document content was created)
* insert Translation(Dokument.Kontext.Dokumentationszeitraum ^short, en, Period of performance of the activity)
* insert Translation(Dokument.Kontext.Dokumentationszeitraum ^definition, en, Period during which the act or procedure described in the document was performed)
* insert Translation(Dokument.Kontext.Einrichtungsart ^short, en, Type of facility of the activity)
* insert Translation(Dokument.Kontext.Einrichtungsart ^definition, en, Type of facility in which the act or procedure was performed on the patient)
* insert Translation(Dokument.NlpProcessingStatus ^short, en, NLP processing status)
* insert Translation(Dokument.NlpProcessingStatus ^definition, en, Processing status the document has reached in an NLP pipeline; several entries together describe the processing state reached)
* insert Translation(Dokument.NlpProcessingStatus.Status ^short, en, Processing status)
* insert Translation(Dokument.NlpProcessingStatus.Status ^definition, en, Reached processing status from the CodeSystem MII CS Dokument NLP Processing Status)

Invariant: mii-iv-dokument-anhang
Description: "Ein Anhang ist entweder Binärdaten oder Verweis: genau eines von Daten und DokumentenUrl MUSS angegeben sein."
Severity: #error
Expression: "$this.Daten.exists() xor $this.DokumentenUrl.exists()"
* insert Translation(human, en, An attachment is either binary data or a reference: exactly one of Daten and DokumentenUrl SHALL be present.)
