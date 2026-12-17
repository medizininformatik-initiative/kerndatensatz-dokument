<!-- markdownlint-disable MD041 -->
<!-- German translation of the English default page input/pagecontent/version-history.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- Deutsche Übersetzung. Die englische Standardseite liegt unter
     input/pagecontent/version-history.md — beide Dateien müssen dasselbe
     aussagen. Quelle: kerndatensatz-basis input/pagecontent/version-history.md
     (Branch main); der Release-Prozess ist die Seite "Module Release Workflow"
     des MII-Meta-Wikis
     (https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow). -->


### Versionsschema

Das Modul **Dokument** folgt dem KDS-Schema der Kalender-Versionierung
(CalVer) in einer SemVer-kompatiblen numerischen Form:

* Format **`JJJJ.MINOR.PATCH[-label]`** — die aktuelle Version ist
  `2027.0.0-rc.1`;
* **`JJJJ`** — das Jahr, in dem der Leitfaden gilt und genutzt werden soll; es
  tritt an die Stelle der Major-Version;
* **`MINOR`** — wird für nicht brechende Ergänzungen und Präzisierungen erhöht;
* **`PATCH`** — wird für Korrekturen und Fehlerbehebungen erhöht;
* **`label`** — optionales Vorab- oder Build-Label, z. B. `draft`, `ballot` oder
  `cibuild`.

### Versionen vergleichen

Stabile Releases lassen sich vergleichen, indem die numerischen Bestandteile als
SemVer-artiges `<major>.<minor>.<patch>` gelesen werden, mit dem Kalenderjahr
als Major-Komponente: `2026.1.0` ist neuer als `2026.0.3`. Labels kennzeichnen
den Vorab- oder Build-Status; zwischen Labels wird keine Reihenfolge abgeleitet.

### Artefakt-Versionen

Alle veröffentlichten FHIR-Artefakte im Paket tragen dieselbe Version wie der
Leitfaden und sein Paket. Ein Artefakt kann daher beim Release eine neue Version
erhalten, obwohl es selbst unverändert geblieben ist. Die maschinenlesbaren
Metadaten, die Versionsalgorithmus, Versionierungs-Politik, Paketquelle und
Manifest-Parameter deklarieren, beschreibt die Seite
[Metadaten-Übersicht](metadata.html).

### Release-Prozess

Releases folgen dem
[Module Release Workflow](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow):
Die Version wird im Release-Branch angehoben, der Changelog-Eintrag geschrieben,
die Validierungs-Workflows laufen auf dem Release-Pull-Request, und nach dem
Merge wird das Release getaggt. Die Änderungen jeder veröffentlichten Version
verzeichnet die [Änderungshistorie](changes.html).

### Versionsvergleich

Der IG Publisher kann dem veröffentlichten Leitfaden einen **maschinell
erzeugten Versionsvergleich** beifügen. Er ergänzt die Änderungshistorie: Die
Änderungshistorie erklärt *warum* und *was zu tun ist*, der Vergleich zeigt,
*was sich genau geändert hat*. Dieser Leitfaden enthält bislang keinen: Der
Vergleich setzt die Publikationshistorie des Leitfadens (`package-list.json`)
unter seiner kanonischen URL voraus, und die MII-Website stellt diese Datei
dort nicht bereit; das tut nur die Publikationsseite des Leitfadens auf GitHub
Pages.

**Wo er liegt.** Der Bericht ist Teil der veröffentlichten Website selbst:
`comparison-v<Vorversion>/index.html` neben den Seiten des Leitfadens,
verlinkt aus dem QA-Bericht. Der Index listet die verglichenen
Artefakt-Paare; jedes Paar verlinkt eine Detailseite mit drei Ansichten — der
**Differenz**-Analyse (was sich Element für Element geändert hat), der
**Vereinigung** (alles, was eine der beiden Versionen erlaubt) und dem
**Schnitt** (nur was beide Versionen erlauben).

**Wie er erzeugt wird.** Der Vorversions-Vergleicher des IG Publishers lädt
das Paket des vorherigen Releases, ordnet jedes Profil, ValueSet und
CodeSystem über die kanonische URL seinem Gegenstück zu, vergleicht die Paare
und rendert den Bericht in die Build-Ausgabe — er wird also mit der Website
veröffentlicht, ohne zusätzlichen Deployment-Schritt. Aktiviert wird er über den Parameter `version-comparison` — einen
offiziellen IG-Publisher-Parameter aus der
[ig-parameters-Registry](https://hl7.org/fhir/tools/en/CodeSystem-ig-parameters.html),
durchgereicht über die `sushi-config.yaml`. Zwei Voraussetzungen müssen dafür
erfüllt sein: eine Publikationshistorie an der kanonischen URL und ein ladbares
Vorversions-Paket. Dieses Modul setzt `version-comparison: "2026.0.1"`, den
letzten finalen Release; das Paket lädt der Publisher aus der FHIR-Registry.
Die Publikationshistorie an der kanonischen URL liefert die MII-Website derzeit
nicht aus. Solange das so ist, entsteht kein Vergleichsbericht, und die
QA-Seite vermerkt den Vergleich als nicht möglich. Der Wert `n/a` ist der
dokumentierte Weg, den Vergleich abzuschalten.

**Abschalten.** Die Repository-Variable `ENABLE_VERSION_COMPARISON=false`
schaltet den Vergleich des Publishers in allen Build-Workflows dieses Moduls ab:
Der Build setzt dann `version-comparison: n/a`, auch wenn der Parameter in der
`sushi-config.yaml` fehlt.
