<!-- German translation of the English default page input/pagecontent/implementer-guidance.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- markdownlint-disable MD041 MD007 -->
<!-- MD007: die eingerueckte Standard-Liste im Abschnitt "Referenzen" ist die
     verbatim uebernommene Einrueckung der Simplifier-Quellseite. -->

Fachlicher Kontext des Moduls **Dokument** für DIZ-Implementierende: die Bezüge zu den übrigen MII KDS-Modulen und die externen Standards, zu denen das Modul kompatibel gehalten wird.

### Kontext

Medizinische Dokumente sind entscheidend für eine umfassende Patientenversorgung, die Nachvollziehbarkeit von Diagnosen und Behandlungen sowie die Einhaltung rechtlicher und wissenschaftlicher Standards. Sie spielen auch eine wichtige Rolle bei der Abrechnung medizinischer Leistungen und unterstützen eine effiziente Ressourcenplanung im Gesundheitssystem.

Sowohl die technischen als auch inhaltlichen Anforderungen der Dokumentation im Gesundheitswesen unterliegen einer hohen Dynamik. In der Folge haben sich zwischen den Häusern große Unterschiede in Bezug auf die Informationsstrukturen entwickelt. Insbesondere die Archivierung und Auffindbarkeit gehen mit einer hohen Diversität in Bezug auf Metadaten einher.

Im Kontext der MII-Kerndatensätze wird mit dem MII KDS-Modul Dokument ein abgestimmtes, nationales Konzept eingeführt, welches sich an gängigen CodeSystemen und ValueSets orientiert und einen interoperablen Umgang mit medizinischen Dokumenten orchestriert.

### Beziehung zu anderen MII KDS-Modulen

Dieses MII KDS-Modul greift bei bestimmten Datenelementen auf existierende Vorarbeiten aus anderen MII KDS-Modulen zurück, um eine Harmonisierung zu erzielen und die Kompatibilität zu erhöhen. Im Nachfolgenden werden die Abhängigkeiten zu diesen Vorarbeiten beschrieben.

| MII KDS-Modul | Beschreibung des Bezugs | Verpflichtende Nutzung |
|---|---|---|
| [Person (im Basismodul)](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.base) | Die Mehrheit medizinischer Dokumentation bezieht sich auf Patient:innen. Hierfür wird das MII KDS-Modul Person genutzt um die Verbindung von Patient:in zu Dokument zu referenzieren. In manchen Fällen liegt der Fokus der Dokumentation auf medizinischen Objekten, Procedere oder Verwaltungsakten. Nur aus diesem Grund ist die Referenz auf das MII KDS-Modul Person lediglich als optional gekennzeichnet (`subject` 0..1, Must Support). | Ja (sofern ein Patientenbezug besteht) |
| [Fall (im Basismodul)](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.base) | Soweit das referenzierte Dokument einen Bezug zu einem Kontakt mit einer Gesundheitseinrichtung herstellt, sollte direkt auf die am besten geeignete Kontaktebene des MII KDS-Moduls Fall verwiesen werden. Diese Ebene ist typisch vom Dokumenttyp abhängig. | Nein |

### Nutzung durch andere MII KDS-Module

Die Grundlage des MII KDS-Moduls bildet die [FHIR DocumentReference](https://www.hl7.org/fhir/R4/documentreference.html). FHIR DocumentReferences werden bereits in anderen MII KDS-Modulen verwendet. Wir empfehlen die Umstellung auf das hier spezifizierte MII KDS-Modul.

Für den Fall, dass die spezifizierten Dokumentkategorien und -typen die Anforderungen einer Domäne nicht adäquat abbilden können, ist die Nutzung weiterer Domänen-spezifischer CodeSysteme und ValueSets erlaubt.

| MII KDS-Modul | Beschreibung des Bezugs | Verpflichtende Nutzung |
|---|---|---|
| [Consent](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.consent) | Das MII KDS-Modul referenziert Einwilligungsdokumente in z.B. gescannter Form. Ein Fall-Bezug ist denkbar. | Nein |
| [Studie](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.studie) | Das MII KDS-Modul referenziert Studienunterlagen. Dokumente können auch ohne Patientenbezug vorliegen. | Nein |
| [Bildgebung](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.bildgebung) | Das MII KDS-Modul referenziert Dokumente als Ersatz für strukturierte Diagnostische Berichte. | Nein |
| [Molgen Befund](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.molgen) | Das MII KDS-Modul referenziert eine Reihe von Dokumenttypen, die jedoch an existierende Standards gebunden sind. | Nein |
| [Meta](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.meta) | Das MII KDS-Modul erweitert zahlreiche Profile um Definitionen von Suchparametern - so auch zum MII KDS-Modul Dokument. | Nein |

### Referenzierte Standards

Das MII KDS-Modul Dokument ist darauf ausgelegt, dass Instanzen folgender FHIR-basierten Standards gleichzeitig kompatibel sein können:

  * [KBV Basis-Profile mit Medizinischen Informationsobjekten (MIO)](https://simplifier.net/base1x0) – Profil zum Verweis auf externe oder angehängte Dokumente
  * [Gematik Informationstechnische Systeme im Krankenhaus (ISiK) Dokumentenaustausch, Stufe 6](https://simplifier.net/packages/de.gematik.isik/6.0.0)  - Profil zur Abbildung erforderlicher Metadaten für den Dokumentenaustausch
  * [IHE Mobile access to Health Documents (MHD)](https://profiles.ihe.net/ITI/MHD) - Profil zum Austausch von Gesundheitsdokumenten über mobile Anwendungen, mobile Geräte oder anderen Systemen, die ressourcen- und plattformbeschränkt sind

Die vorliegende Spezifikation ist an der FHIR-Kernspezifikation zur [DocumentReference-Ressource](https://www.hl7.org/fhir/R4/documentreference.html#resource) orientiert. Die bestehenden der [KBV Basis-Profile](https://simplifier.net/base1x0), des [Gematik ISiK](https://simplifier.net/packages/de.gematik.isik/6.0.0) und von [IHE MHD](https://profiles.ihe.net/ITI/MHD) sind bei der Modellierung bzgl. einer Widerspruchsfreiheit (siehe Seite [Kompatibilität](kompatibilitaet.html)) berücksichtigt worden. Wichtig ist hierbei zu beachten, dass eine Kompatibilität aus der klinischen Routine zu der Referenz Dokument gewährleistet werden kann, aber keine Rückwärtskompatibilität in die Routine vorgesehen ist. Siehe auch das Paketabhängigkeitsdiagramm:

[![Paketabhängigkeiten des MII KDS-Moduls Dokument](Paketabhaengigkeiten.svg)](Paketabhaengigkeiten.svg)

Die im Diagramm gezeigten Pakete
`de.medizininformatikinitiative.kerndatensatz.person` und
`de.medizininformatikinitiative.kerndatensatz.fall` werden seit dem
KDS-Release 2026 innerhalb des Basismoduls
(`de.medizininformatikinitiative.kerndatensatz.base`) ausgeliefert; die
Canonical-URLs der referenzierten Profile sind unverändert. Das Diagramm zeigt
den vom NSG freigegebenen Stand.


Dadurch ist es möglich Ressourcen so zu attributieren, dass sie gleichzeitig MII KDS als auch ISiK bzw. IHE valide sind. Auch sind ISiK und IHE Module prinzipiell kompatibel, jedoch empfehlen wir in der Nutzung sowohl die Angabe des `type` (aus KDL /ISiK) und `category` (aus IHE), die keines der beides Profile ISiK, IHE gleichzeitig anbietet.

Dabei wurde ein Abgleich aller Datenelemente sowie der verwendeten Terminologie durchgeführt und im [Dokument-Profil](StructureDefinition-mii-pr-dokument-dokument.html) abgebildet. Die Kardinalitäten sind offen gestaltet, sodass in dieser Hinsicht keine (weiteren oder neuen) Einschränkungen eingeführt wurden. Die in den abgeglichenen Profilen verwendete Terminologie wurde im [Dokument-Profil](StructureDefinition-mii-pr-dokument-dokument.html) einbezogen und abgebildet.

Personenbezogene Dokumente werden einer Person (Profile Patient bzw. PatientPseudonymisiert des Basismoduls) zugeordnet (`subject`, 0..1). De-Identifizierte Dokumente sind über die Sicherheitsstufe (`securityLabel`) entsprechend markiert. Die datenhaltende Stelle ist hier verantwortlich, nur auf entsprechende anonymisierte bzw. pseudonymisierte Varianten anderer MII Module zu verweisen. Wo immer möglich wird ein Fallzusammenhang (MII KDS-Modul Fall) definiert – nach Möglichkeit auf die relevanteste Ebene des Fallstufenmodells (`context.encounter`). Im Paketabhängigkeitsdiagramm (oben) sind die Zusammenhänge zwischen den MII Modulen grün dargestellt.

Wir empfehlen den auch in ISiK verwendeten [DVMD KDL-Standard](https://simplifier.net/kdl) für die präzise Typbeschreibung (`type`) sowie die [IHE XDS Class-Codes](https://art-decor.org/art-decor/decor-valuesets--ihede-?id=1.2.276.0.76.11.32&effectiveDate=2018-07-13T13:23:15&language=de-DE) für die gröbere Dokumentkategorie (`category`) zu verwenden. [IHE XDS Type- und Class-Codes können eindeutig aus KDL hergeleitet werden.](https://simplifier.net/packages/dvmd.kdl.r4/2026.0.0) Weitere Kodierungen wie Hauscodes, SNOMED CT oder LOINC sind optional möglich.

### Herkunftsprojekt

Projekte wie die Methodenplattform GeMTeX bauen aus Texten der
Patientenversorgung Dokumentenarchive und Korpora auf, einschließlich der
Zwischenergebnisse einer NLP-Pipeline. Ein Standort kann das Projekt angeben, in
dessen Rahmen eine Dokumentenressource erzeugt oder aufbereitet wurde: ihr
Herkunftsprojekt, unabhängig von der Initiative, die das Projekt fördert.
Gemeint ist weder das Datennutzungsprojekt, für das Daten bereitgestellt werden,
noch ein Förderkennzeichen.

- **Element.** Das Profil bietet den optionalen Slice
  `meta.tag:herkunftsprojekt`. Er ist kein Must-Support-Element. Ein Dokument, das
  zu mehreren Projekten gehört, trägt mehrere Tags, und Tags anderer Systeme
  bleiben erlaubt.
- **Codes.** Der Slice ist (required) an
  [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.html)
  gebunden, mit den Codes aus
  [MII CS Meta Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.html).
  Steht ein Projekt in der Liste, wird sein Code verwendet. Der Code bleibt
  bestehen, wenn das Projekt umbenannt wird, in eine neue Förderphase geht oder
  die Initiative wechselt. Für ein noch nicht geführtes Projekt gibt es in
  diesem CodeSystem keinen gültigen Code; bis es aufgenommen ist, kann ein
  Standort es mit einem Tag eines eigenen Systems kennzeichnen, der dann
  außerhalb des Slices liegt. Sobald eine veröffentlichte Version des
  CodeSystems das Projekt führt, fügt der Standort den Tag mit dem Code des
  Projekts hinzu und kann den Tag des eigenen Systems entfernen.
- **Suche.** Unterstützt der Server den Standard-Suchparameter `_tag`, lassen
  sich die Dokumente eines Projekts damit finden; `_tag` gehört nicht zum
  CapabilityStatement dieses Moduls. Beim Code wird zwischen Groß- und
  Kleinschreibung unterschieden, und das Zeichen `|` wird als `%7C` gesendet
  (hier unkodiert dargestellt):

  `GET [base]/DocumentReference?_tag=https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt|GEMTEX`
- **Grenzen.** Tags sind Metadaten: Sie lassen sich ohne neue Ressourcenversion
  ändern, und Server oder Übertragungsschritte können sie ändern oder entfernen.
  Wo die Herkunft nachvollziehbar belegt sein muss, ist eine
  `Provenance`-Ressource der bessere Ort.
- **Provenance-Konzept.** Der Tag ist das erste Referenzbeispiel für das
  Provenance-Konzept der Taskforce Metadaten, das Aussagen über eine Ressource
  als Tags aus zentral gepflegten Vokabularen festhält.
- **Beispiele.** Die drei Dokumente, die die NLP-Pipeline aus dem Original
  ableitet, tragen den Tag:
  [Klartext-Dokument](DocumentReference-AmandaAlzheimerKlartextDokument.html),
  [deidentifiziertes Dokument](DocumentReference-AmandaAlzheimerDeIdentifiziertesDokument.html)
  und [annotiertes Dokument](DocumentReference-AmandaAlzheimerAnnotiertesDokument.html).

Das Attribut *Herkunftsprojekt* ist eine vorgeschlagene Ergänzung des
Informationsmodells. Es ist beim NSG eingereicht; der Beschluss steht aus
([Issue 75](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/75)).

---

Die feldweise Gegenüberstellung zu ISiK Dokumentenaustausch, KBV MIO Basis und
IHE MHD steht auf der Seite [Kompatibilität](kompatibilitaet.html); die
technischen Artefakte des Moduls finden sich unter [Profile](profiles.html).
Die KDS-weiten Konformitätsanforderungen (Anforderungssprache, Must-Support,
Umgang mit fehlenden Daten) pflegt zentral das
[Meta-Modul](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance);
sie gelten für dieses Modul unverändert.
