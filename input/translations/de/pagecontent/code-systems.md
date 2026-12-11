<!-- markdownlint-disable MD041 -->
<!-- German translation of the English default page input/pagecontent/code-systems.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- Standardsprachseite (Deutsch; DE-first). Englische Übersetzung:
     input/translations/en/pagecontent/code-systems.md (aufgeteilt aus
     der früheren Seite terminology.md gemäß der TF-KDS-abgestimmten Menüstruktur).
     Der IG-Publisher listet die CodeSystems auf den Artefakt-Seiten
     automatisch; hier stehen die MII-Hinweise dazu.
     Die Prosa der Simplifier-Seite "Terminologien" (MIIIGModulDokument/
     TechnischeImplementierung/Terminologien) ist hier wortgetreu übernommen;
     die render-Direktiven der Simplifier-Seite sind durch eingebettete
     Fragmente bzw. Verweise auf die vom IG-Publisher erzeugten Artefaktseiten
     ersetzt. Die Abschnitte zu den definierten und den verwendeten ValueSets
     stehen auf der Seite value-sets.md. -->

Diese Seite beschreibt die CodeSystems des Moduls **Dokument**. Die darauf
aufbauenden ValueSets
beschreibt die Seite [ValueSets](value-sets.html).

> **Wichtig:** CodeSystem-Ressourcen externer Terminologien (z. B. ICD-10-GM, OPS,
> SNOMED CT) werden in diesem Modul **nicht** publiziert, sondern über den
> zentralen KDS-Terminologieserver (SU-TermServ) bezogen:
> [https://mii-termserv.de/](https://mii-termserv.de/).
{: .ig-highlight .ig-highlight-blue}

Die folgenden Abschnitte beschreiben die in diesem Modul definierten CodeSystems; Lizenzhinweise zu externen Terminologien stehen bei den jeweiligen Herausgebern (siehe [Urheberrecht und Lizenz](index.html#urheberrecht-und-lizenz)).

---

In diesem Modul definierte CodeSystems, beim Build aus dem Paket gelesen (Beschreibung in der Quellsprache der Ressource):

{% sql {
 "query" : "select distinct c.Name, r.Web, c.Status, c.Description from CodeSystemList c join Resources r on r.Key = c.ResourceKey where c.ViewType = 1 and (c.Url like 'https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/%' or c.Url = 'https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt') order by c.Name",
 "class" : "grid sql-table",
 "columns" : [
  { "title" : "CodeSystem", "type" : "link", "source" : "Name", "target" : "Web" },
  { "title" : "Status", "type" : "text", "source" : "Status" },
  { "title" : "Beschreibung", "type" : "markdown", "source" : "Description" }
 ]
} %}

### Klassifikation von NLP-Verarbeitungsergebnissen

Die Konzepte des CodeSystems
[MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.html)
zeigt die folgende Übersicht; das zugehörige ValueSet ist
[MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.html)
(siehe auch die Extension
[NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.html)).

{% include CodeSystem-mii-cs-dokument-nlp-processing-status-content-de.xhtml %}

### Herkunftsprojekte

Das CodeSystem
[MII CS Meta Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.html)
führt Projekte, in deren Rahmen Ressourcen erzeugt oder aufbereitet werden,
unabhängig von der fördernden Initiative. Das Profil nutzt es, um das
Herkunftsprojekt eines Dokuments anzugeben (siehe
[Herkunftsprojekt](implementer-guidance.html#herkunftsprojekt)); das zugehörige
ValueSet ist
[MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.html).

- **Umfang.** Den Erstbestand bilden die konsortienübergreifenden Projekte, wie
  sie die Website der Medizininformatik-Initiative am 9. Dezember 2026 unter
  „Use Cases und Projekte“ führte. Konsortien, konsortienspezifische Use Cases und
  Nachwuchsgruppen sind nicht enthalten. Weitere Projekte, auch anderer
  Initiativen, kommen mit einer neuen Version hinzu; ein Code bleibt gültig, wenn
  sein Projekt beendet ist.
- **Codes.** Ein Code ist das Akronym des Projekts in Großbuchstaben, nur mit den
  Buchstaben A–Z, den Ziffern 0–9 und dem Bindestrich. Der Anzeigename ist die
  aktuelle Schreibweise des Projektnamens, und die Definition ist der offizielle
  Projekttitel.
- **Beständige Codes.** Ein Code bleibt bestehen, wenn sein Projekt umbenannt
  wird, in eine neue Förderphase geht oder die Initiative wechselt; Dokumente, die
  vor der Änderung getaggt wurden, werden so weiter mit demselben Code gefunden.
  Frühere und abweichende Kurznamen stehen als Designationen, zum Beispiel
  *MiHUBx*, bis 2025 der Name von *MiHUB*. Ein Folgeprojekt, das als eigenes
  Projekt neben seinem Vorgänger geführt wird, erhält einen eigenen Code, zum
  Beispiel *INTERPOLAR* nach *POLAR_MI*.
- **Ort.** Das CodeSystem ist vorerst in diesem Modul definiert und soll in das
  Modul Meta umziehen. Pflege und Umzug sind mit der Taskforce Metadaten
  abgestimmt; der Umzug folgt nach dem Gesamtrelease 2027. Es trägt schon seine
  künftige Canonical-URL
  (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt`),
  damit sich das System gespeicherter Tags beim Umzug nicht ändert. Die Kopie in
  diesem Modul entfällt, sobald das Modul Meta das CodeSystem veröffentlicht.

{% include CodeSystem-mii-cs-meta-herkunftsprojekt-content-de.xhtml %}

Die in diesem Modul definierten sowie die aus anderen Spezifikationen verwendeten
ValueSets beschreibt die Seite [ValueSets](value-sets.html).
