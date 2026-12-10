# CodeSystems - MII IG Dokument v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* **CodeSystems**

## CodeSystems

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

Diese Seite beschreibt die CodeSystems des Moduls **Dokument**. Die darauf aufbauenden ValueSets beschreibt die Seite [ValueSets](value-sets.md).

> **Wichtig:** CodeSystem-Ressourcen externer Terminologien (z. B. ICD-10-GM, OPS, SNOMED CT) werden in diesem Modul **nicht** publiziert, sondern über den zentralen KDS-Terminologieserver (SU-TermServ) bezogen: [https://mii-termserv.de/](https://mii-termserv.de/).

Die folgenden Abschnitte beschreiben die in diesem Modul definierten CodeSystems; Lizenzhinweise zu externen Terminologien stehen bei den jeweiligen Herausgebern (siehe [Urheberrecht und Lizenz](index.md#urheberrecht-und-lizenz)).

-------

In diesem Modul definierte CodeSystems, beim Build aus dem Paket gelesen (Beschreibung in der Quellsprache der Ressource):

| | | |
| :--- | :--- | :--- |
| CodeSystem | Status | Beschreibung |
| [MII_CS_Dokument_NLP_Processing_Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) | active | Status der NLP-Verarbeitung des referenzierten Dokuments |
| [MII_CS_Meta_Projekt](CodeSystem-mii-cs-meta-projekt.md) | active | Projekte der Medizininformatik-Initiative. Enthalten sind die auf der MII-Website unter „Use Cases und Projekte“ geführten konsortienübergreifenden Projekte (Stand 09.12.2026); Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte werden bei Bedarf mit einer neuen Version ergänzt. Codes bleiben nach dem Ende eines Projekts gültig. Der Code ist das Akronym in Großbuchstaben (A-Z, 0-9, Bindestrich), die Definition der offizielle Projekttitel. |

### Klassifikation von NLP-Verarbeitungsergebnissen

Die Konzepte des CodeSystems [MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.md) zeigt die folgende Übersicht; das zugehörige ValueSet ist [MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.md) (siehe auch die Extension [NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.md)).

### Projekte der MII

Das CodeSystem [MII CS Meta Projekt](CodeSystem-mii-cs-meta-projekt.md) führt Projekte der Medizininformatik-Initiative. Das Profil nutzt es, um das Herkunftsprojekt eines Dokuments anzugeben (siehe [Herkunftsprojekt](implementer-guidance.md#herkunftsprojekt)); das zugehörige ValueSet ist [MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.md).

* **Umfang.** Enthalten sind die konsortienübergreifenden Projekte, die die MII-Website unter „Use Cases und Projekte“ führt (Stand 9. Dezember 2026). Konsortien, konsortienspezifische Use Cases und Nachwuchsgruppen sind nicht enthalten. Weitere Projekte kommen mit einer neuen Version hinzu; ein Code bleibt gültig, wenn sein Projekt beendet ist.
* **Codes.** Ein Code ist das Akronym des Projekts in Großbuchstaben, nur mit den Buchstaben A–Z, den Ziffern 0–9 und dem Bindestrich. Der Anzeigename behält die Schreibweise der MII-Website, und die Definition ist der offizielle Projekttitel.
* **Ort.** Das CodeSystem ist vorerst in diesem Modul definiert und soll in das Modul Meta umziehen. Es trägt schon seine künftige Canonical-URL (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-projekt`), damit sich das System gespeicherter Tags beim Umzug nicht ändert. Die Kopie in diesem Modul entfällt, sobald das Modul Meta das CodeSystem veröffentlicht.

Die in diesem Modul definierten sowie die aus anderen Spezifikationen verwendeten ValueSets beschreibt die Seite [ValueSets](value-sets.md).

