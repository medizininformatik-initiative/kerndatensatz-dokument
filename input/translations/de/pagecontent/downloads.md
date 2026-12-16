<!-- markdownlint-disable MD041 -->
<!-- German translation of the English default page input/pagecontent/downloads.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- Standardsprachseite (Deutsch). Die englische Übersetzung liegt unter
     input/translations/en/pagecontent/downloads.md — beide Dateien müssen dasselbe aussagen. Quelle: kerndatensatz-basis
     input/pagecontent/downloads.md (Branch main).

     Die `../<datei>`-Links unten zeigen auf die Artefakte, die der IG-Publisher
     NEBEN die gerenderten Seiten schreibt. Der Publisher trägt sie NICHT von
     selbst in eine Fließtext-Seite ein — diese Seite IST die Download-Liste.
     Halten Sie sie deshalb mit dem in Einklang, was der Build tatsächlich
     erzeugt (z. B. entfiele examples.xml.zip bei `excludexml: true` in
     sushi-config.yaml). Die Links funktionieren nur in der veröffentlichten
     Ausgabe, nicht in einer lokalen Vorschau dieser Markdown-Datei. -->


Diese Seite verlinkt die herunterladbaren Artefakte des Moduls
**Dokument**.

### Paketdatei

Die Paketdatei ist ein FHIR-Paket im NPM-Format, wie es die meisten
FHIR-Werkzeuge verwenden. Sie enthält alle ValueSets, Profile, Extensions sowie
die Liste der Seiten und URLs dieses Leitfadens in dieser Version. Sie SOLLTE die
erste Wahl sein, wann immer Implementierungsartefakte erzeugt werden, denn sie
trägt alle Regeln, die die Profile gültig machen. Implementierende müssen
darüber hinaus den Inhalt der Spezifikation und die einschlägigen Profile kennen,
um eine konforme Umsetzung zu bauen — siehe die FHIR-Dokumentation zur
[Validierung von Profilen und Ressourcen](http://hl7.org/fhir/R4/validation.html).

* [Paket (komprimierter Ordner)](../package.tgz){::download="true"}

Wer dieses Paket mit seinen Abhängigkeiten lädt (etwa in einem Validator),
braucht zusätzlich `kbv.all.terminology.allergyintolerance` 1.0.0 und
`bfarm.terminologien.icdo3` 2019.0.0. Sie kommen über das Basismodul
(`de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0) hinzu und sind
nur über den Zentralen Terminologieserver des BfArM
([terminologien.bfarm.de](https://terminologien.bfarm.de)) erhältlich, nach
Annahme seiner Downloadbedingungen; Paket-Registries und Simplifier führen sie
nicht. Die Downloadbedingungen erlauben keine Weitergabe der Pakete.

### Herunterladbare Kopie dieses Leitfadens

Eine herunterladbare Fassung des gerenderten Leitfadens für den lokalen Betrieb:

* [Herunterladbare Kopie (komprimierter Ordner)](../full-ig.zip)

### Beispiele

Alle Beispiele dieses Leitfadens:

* [XML (komprimierter Ordner)](../examples.xml.zip)
* [JSON (komprimierter Ordner)](../examples.json.zip)

### Konsolidierte CSV- und Excel-Darstellungen der Profile

Die Profilinformationen des gesamten Leitfadens in einer einzigen CSV- oder
Excel-Datei — nützlich für Testende und Analysierende, die Element-Eigenschaften
profilübergreifend in einer Tabelle sichten wollen:

* [CSV (komprimierter Ordner)](../csvs.zip)
* [Excel (komprimierter Ordner)](../excels.zip)

### Schematrons

* [Schematrons (komprimierter Ordner)](../schematrons.zip)

### ImplementationGuide-Ressource

Die `ImplementationGuide`-Ressource trägt die technischen Details dieser
Veröffentlichung einschließlich ihrer Abhängigkeiten und
Veröffentlichungsparameter. Sie ist auf der Seite
[MII-ImplementationGuide-Ressource](ImplementationGuide-mii-ig-dokument.html)
dokumentiert.

* [XML](../ImplementationGuide-mii-ig-dokument.xml)
* [JSON](../ImplementationGuide-mii-ig-dokument.json)

### Paket-Registry

Das FHIR-Package ist zusätzlich in der Simplifier-Package-Registry
veröffentlicht:
[`de.medizininformatikinitiative.kerndatensatz.dokument`](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.dokument).
