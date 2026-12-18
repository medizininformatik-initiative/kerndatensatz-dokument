<!-- markdownlint-disable MD041 -->
<!-- German translation of the English default page input/pagecontent/changes.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- Deutsche Übersetzung. Die englische Standardseite liegt unter
     input/pagecontent/changes.md — beide Dateien müssen dasselbe aussagen. Struktur aus kerndatensatz-basis
     input/pagecontent/changes.md (Branch main) — ein Abschnitt je Version,
     neueste zuerst — und aus der MII-Release-Notes-Vorlage
     (kerndatensatz-meta/implementation-guides/MedizininformatikInitiative-ImplementationGuide-Template/
     MII-IG-Modul--Modul/Release-notes.page.md), die "Keep a Changelog" vorgibt.

     Pflegeregel: Für jedes Release oben einen neuen Abschnitt
     `### Version <x>` ergänzen, in BEIDEN Sprachen, als Teil des
     Release-Pull-Requests. Einen veröffentlichten Abschnitt danach nicht mehr
     ändern. -->

Diese Seite enthält einen Changelog mit Beschreibung der Änderungen zwischen
Versionen.

Sie hält die Änderungen zwischen den veröffentlichten Versionen des
Moduls **Dokument** fest, die neueste Version zuerst, und folgt
[Keep a Changelog](https://keepachangelog.com/de/1.1.0/) und dem
KDS-CalVer-Schema, das die Seite [Versionierung](version-history.html)
beschreibt.

Jede Version erhält einen eigenen Abschnitt mit dem Release-Datum und den nach
Kategorien gruppierten Änderungen:

* **Hinzugefügt** — neue Profile, Extensions, ValueSets, Suchparameter, Seiten.
* **Geändert** — geänderte Einschränkungen, Bindings, Hinweise oder
  Dokumentation.
* **Abgekündigt** — Artefakte, die noch existieren, aber nicht mehr genutzt
  werden sollen.
* **Entfernt** — zurückgezogene Artefakte.
* **Behoben** — Korrekturen von Fehlern.
* **Sicherheit** — Änderungen mit Auswirkung auf Sicherheit oder Datenschutz.

Kategorien ohne Inhalt werden weggelassen. Geht eine Änderung auf ein Issue oder
einen Pull-Request zurück, wird darauf verlinkt.

<div class="ig-highlight ig-highlight-red">
<p><b>Breaking Changes MÜSSEN berichtet und erläutert werden</b></p>
<p>Ein Versionsabschnitt mit einer Breaking Change ist erst vollständig, wenn
er ausdrücklich und in diesem Changelog beantwortet:</p>
<ul>
<li><b>Was genau sich geändert hat</b> zwischen den beiden Versionen — das
Artefakt, das Element, die alte und die neue Einschränkung (nicht nur
„Profil X wurde überarbeitet“).</li>
<li><b>Was das für bestehende Daten bedeutet:</b> Validieren Daten, die der
Vorversion entsprachen, weiterhin gegen die neue Version? Falls nein: welche
Ressourcen und Elemente sind betroffen, und wie zeigt sich der Fehler?</li>
<li><b>Was Implementierende tun sollten:</b> die Empfehlung der Autorinnen
und Autoren zur Migration bestehender Daten auf die neue Version —
Transformationsschritte, Standardwerte, Umkodierungs-Hinweise — oder die
ausdrückliche Aussage, dass kein Migrationspfad bereitgestellt wird, und
warum.</li>
</ul>
<p><b>Was als Breaking Change zählt</b> — behandeln Sie eine Änderung als
Breaking Change, wenn sie eines der Folgenden tut, auch wenn sie klein wirkt:
eine Kardinalität verschärft (<code>0..*</code> → <code>1..1</code>), eine
Binding-Stärke erhöht (example → required), Codes aus einem required-ValueSet
entfernt, ein Element oder einen Slice entfernt oder umbenennt, einen Typ
einengt, eine Invariante oder eine Must-Support-Pflicht hinzufügt oder eine
kanonische URL ändert. Im Zweifel: als Breaking Change berichten.</p>
<p><b>Breaking für wen:</b> benennen Sie beide Perspektiven — <i>gespeicherte
Daten</i> (Instanzen, die gegen die alte Version valide sind) und
<i>Implementierungen</i> (Clients und Server, die dagegen gebaut wurden; ein
entfernter Suchparameter bricht Implementierungen, während jede gespeicherte
Instanz valide bleibt).</p>
<p><b>Die Versionsnummer warnt niemanden.</b> Das KDS-Kalender-Versionsschema
(<code>JJJJ.n.n</code>) trägt kein Major-Signal wie SemVer — dieser
Changelog-Abschnitt ist die <i>einzige</i> Warnung, die Lesende bekommen.</p>
<p><b>Verlinken Sie das technische Delta.</b> Der Versionsvergleich des IG
Publishers (<code>version-comparison</code> in <code>sushi-config.yaml</code>,
derzeit auf 2026.0.1 gesetzt — siehe die Seite <a href="version-history.html">Versionierung</a>
zur Einrichtung und ihren Voraussetzungen); er veröffentlicht einen maschinell erzeugten
Vergleich unter <code>comparison-v&lt;Vorversion&gt;/index.html</code>.
Verlinken Sie ihn aus dem Versionsabschnitt, damit die Erläuterung und der
technische Diff nebeneinanderstehen.</p>
<p>Kennzeichnen Sie solche Einträge deutlich (zum Beispiel mit dem Präfix
<b>BREAKING:</b>), damit sie beim Überfliegen des Abschnitts nicht übersehen
werden können.</p>
</div>

---

### Version 2027.0.1

**Datum** 2026-12-18 · **Status** Release (Release 2027)

Korrigiert das Paket von [2027.0.0](#version-202700). Profile, Extensions,
ValueSets, CodeSysteme, Beispiele und Abhängigkeiten sind bis auf Version und
Datum unverändert; Daten, die zu 2027.0.0 konform sind, sind es daher auch zu
2027.0.1. Ein auf `|2027.0.0` festgelegtes `meta.profile` ist anzupassen.

#### Behoben

* **Paket** — das Paket `2027.0.0` auf Simplifier, auf packages.fhir.org und
  im GitHub-Release ist ein Build-Paket: Seine `package.json` nennt eine
  `file://`-Adresse statt der Adresse dieses Leitfadens und ist als
  `notForPublication` markiert. Links, die andere Leitfäden daraus erzeugen,
  können ins Leere führen. Statt `2027.0.0` ist `2027.0.1` zu verwenden. Das
  Paket `2027.0.0-rc.1` hat denselben Fehler; die Pakete auf dieser Website
  haben ihn nicht

#### Bekannte Probleme

* Unverändert gegenüber [2027.0.0](#version-202700)

---

### Version 2027.0.0

**Datum** 2026-12-18 · **Status** Release (Release 2027)

Finale Version des Release 2027, gebaut gegen die veröffentlichten Module
Meta 2027.0.0 und Basis 2027.0.0. Sie enthält den Release-Kandidaten
[2027.0.0-rc.1](#version-202700-rc1) und die folgenden Änderungen. Die Profile
sind unverändert; bei den Abhängigkeiten ändert sich nur `ihe.formatcode.fhir`.
Der Versionsvergleich gegen 2026.0.1 ist eingerichtet, erzeugt aber erst dann
einen Bericht, wenn die MII-Website die Publikationshistorie unter der
kanonischen URL ausliefert (siehe [Versionierung](version-history.html)).

#### Geändert

* **Status** — der Leitfaden hat den Status `active` statt `draft`, ebenso
  das Beispielszenario der NLP-Pipeline
* **Ansprechpartner** — Marcel Susky (MIRACUM/DigiHub MiHUB) ersetzt Jakob
  Faller als fachlichen Ansprechpartner auf der [Startseite](index.html); Jakob Faller
  leitet das Modul nicht mehr
* **Sprache** — der Leitfaden erscheint wieder standardmäßig auf Englisch,
  Deutsch ist die Übersetzung unter `/de/`, wie bis `2027.0.0-ballot.2`; nur
  `2027.0.0-rc.1` erschien standardmäßig auf Deutsch. Browser in einer
  anderen Sprache als Deutsch oder Englisch landen auf der englischen Fassung;
  `ImplementationGuide.language` ist `en`, die Seitentitel in der
  ImplementationGuide-Ressource sind englisch
  ([#131](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/131))
* **Englische Texte der Artefakte** — die englischen Texte des Logischen
  Modells, des ExampleScenario sowie von CodeSystem und Extension zum
  NLP-Verarbeitungsstatus stehen als Übersetzungs-Extensions im FSH statt in
  Übersetzungskatalogen; die Texte sind unverändert. Die Mapping-Tabelle der
  englischen Seite Logical Models zeigt die englischen Definitionen weiterhin,
  jetzt aus den Übersetzungs-Extensions ([#131](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/131))
* **Profilübersicht** — die Seite [Profile](profiles.html) listet unter
  Differential und Snapshot die sieben Invarianten, die
  `MII_PR_Dokument_Dokument` selbst festlegt (`mii-iv-dokument-dokument-type`,
  `mii-iv-dokument-dokument-category`, `mii-iv-dokument-nlp-1` bis `-nlp-5`);
  für die geerbten Regeln verweist sie auf die Artefaktseite
  ([#124](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/124))
* **Abhängigkeit** — `ihe.formatcode.fhir` 1.4.0 → 1.6.0; CodeSystem und
  ValueSet `formatcode` sind in beiden Versionen gleich
  ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **Seite des ImplementationGuides** — zeigt die Expansionsparameter des
  Leitfadens; die Beschreibung des CapabilityStatements beginnt nicht mehr mit
  Leerzeichen ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **QA** — die verbleibenden Warnungen sind in `input/ignoreWarnings.txt`
  begründet unterdrückt ([#127](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/127))
* **Versionsvergleich** — `version-comparison: "2026.0.1"` ist gesetzt
  ([#128](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/128))

#### Bekannte Probleme

* **eventCodeList** — unverändert gegenüber 2027.0.0-rc.1
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Format-Code** — betrifft auch 2027.0.0-rc.1: das ValueSet
  `MII_VS_Dokument_Format_Code` lässt sich nicht expandieren: `IHEXDSformatCodeINTL` aus `de.ihe-d.terminology` 3.0.1 enthält
  einen Code aus `urn:dicom:uid`, den weder SU-TermServ noch tx.fhir.org
  kennen. Die Seite des ValueSets zeigt daher keine Expansion; die Ablösung
  durch `ihe-de.iti.xds-vs` steht aus, wie beim eventCodeList-Problem
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Annotationen im NLP-Beispiel** — unverändert gegenüber 2027.0.0-rc.1
  ([#103](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/103))

---

### Version 2027.0.0-rc.1

**Datum** 2026-12-17 · **Status** Release-Kandidat 1 (Release 2027)

Erster Release-Kandidat des Release 2027, gebaut gegen die veröffentlichten
Module Meta 2027.0.0 und Basis 2027.0.0. Er löst `2027.0.0-ballot.2` ab; die
finale Version `2027.0.0` folgt zu dem Termin, den die TF KDS festlegt. Einen
maschinell erzeugten Versionsvergleich gibt es für diese Version nicht (siehe
[Versionierung](version-history.html)).

#### Hinzugefügt

* **Herkunftsprojekt** — neues CodeSystem `MII_CS_Meta_Herkunftsprojekt`
  (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt`,
  30 Projekte) und ValueSet `MII_VS_Dokument_Herkunftsprojekt`. Das Profil
  `MII_PR_Dokument_Dokument` erhält den optionalen Slice
  `meta.tag:herkunftsprojekt` (0..\*, nicht Must Support, Binding required;
  das Slicing ist offen), das logische Modell und das Informationsmodell
  das Attribut Herkunftsprojekt (0..\*). Die drei abgeleiteten Dokumente des
  NLP-Beispiels tragen den Tag `GEMTEX`. Das CodeSystem trägt schon die
  URL im Modul Meta, in das es nach dem Release 2027 umzieht. Bestehende
  Ressourcen bleiben gültig. Das Attribut ist beim NSG eingereicht, der
  Beschluss steht aus (siehe Bekannte Probleme)
  ([#98](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/98),
  [#92](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/92))
* **BREAKING: Kombinationsregeln für den NLP-Verarbeitungsstatus** — fünf
  neue Invarianten an der Wurzel von `MII_PR_Dokument_Dokument`, alle mit
  Schweregrad Warnung (Best Practice), prüfen die Status über alle Codings und
  Wiederholungen: `mii-iv-dokument-nlp-1` (`unprocessed` nicht mit einem
  anderen Status), `-nlp-2` (jeder Status nur einmal), `-nlp-3`
  (`format-change` und `content-change` nur mit `preprocessed`), `-nlp-4`
  (`preanno`, `deid` und `semantic` nur mit `annotated`), `-nlp-5`
  (`preanno` mit `deid` oder `semantic`). Gespeicherte Daten bleiben gültig;
  Daten nach den Beispielen aus 2026.0.x erhalten Warnungen aus nlp-3 oder
  nlp-4. Empfehlung: den Oberbegriff (`preprocessed` bzw. `annotated`)
  zusätzlich angeben
  ([#90](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/90))

#### Geändert

* **BREAKING: NLP-Verarbeitungsstatus wiederholbar** — die Extension
  `nlp-processing-status` in `MII_PR_Dokument_Dokument` hat die Kardinalität
  0..\* statt 0..1, wie im Informationsmodell des NSG. Alle Codings aller
  Wiederholungen beschreiben zusammen den erreichten Stand, ihre Reihenfolge
  trägt keine Bedeutung. Gespeicherte Daten bleiben gültig; Implementierungen,
  die die Extension lesen, müssen alle Wiederholungen auswerten. Im logischen
  Modell `MII_LM_Dokument` heißt `Dokumentenbeziehung` jetzt
  `Dokumentenbeziehungen` (die Element-IDs darunter ändern sich); neu sind
  `Erweiterung`, `NlpProcessingStatus.Status` und die Invariante
  `mii-iv-dokument-anhang` (genau eines von Daten und DokumentenUrl); die
  Mapping-Pfade zeigen auf `DocumentReference.content.attachment.*`, für Daten
  und DokumentenUrl auf die Slices `content:Binaerdaten` und `content:Verweis`
  ([#87](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/87))
* **BREAKING: KDL 2026.0.0** — `dvmd.kdl.r4` 2025.0.1 → 2026.0.0. Neu sind
  AM160114, DG020116 und VL010109, entfernt wird kein Code; AM010103 heißt
  „Kostenübernahme“ (statt „Kostenübernahmeverlängerung“), das Display von
  UB140102 ist korrigiert, AM010206 ist abgekündigt. Codings mit dem
  KDL-2025-Display von AM010103 oder UB140102 bestehen die Display-Prüfung
  des required-Bindings nicht mehr; das Display ist zu aktualisieren. ISiK
  6.0.0 hängt weiter von KDL 2025 ab (siehe [Kompatibilität](kompatibilitaet.html))
  ([#77](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/77))
* **SNOMED CT German Edition 20261115** — die ValueSets Typ, Kategorie,
  Einrichtungsart und Fachgebiet und das Expansions-Manifest beziehen SNOMED CT
  aus `http://snomed.info/sct/11000274103/version/20261115` statt aus der
  International Edition 20260701, wie es die Terminology Version Policy für
  2027 vorsieht. Typ, Kategorie und Einrichtungsart expandieren zu denselben
  Codes, Fachgebiet erhält 1409616001 und 1409617005
  ([#94](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/94),
  [#110](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/110))
* **Abhängigkeiten** — `kerndatensatz.meta` 2027.0.0 und `kerndatensatz.base`
  2027.0.0 (statt jeweils 2027.0.0-ballot); `hl7.fhir.uv.crmi` 3.0.0-ballot
  (statt 2.0.0), `hl7.terminology.r4` 7.5.0 (statt 7.1.0) und
  `hl7.fhir.uv.extensions.r4` 5.4.1 (statt 5.2.0), wie im Modul Meta. Die drei
  genutzten Suchparameter aus Meta sind bis auf Versions- und Datumsangaben
  unverändert
  ([#99](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/99),
  [#106](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/106),
  [#118](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/118)).
  Die Profile aus Basis, auf die dieses Modul verweist, ändern sich wie folgt;
  keine dieser Änderungen betrifft die Artefakte oder Beispiele dieses Moduls:
  * `MII_PR_Person_Patient`: neue optionale Must-Support-Extension
    `sexParameterForClinicalUse` (0..\*); das Binding von
    `recordedSexOrGender.extension:value.value[x]` wechselt von preferred zu
    extensible; die Invariante `pat-cnt-2or3-char` an den Adress-Slices
    akzeptiert ein Land nur noch über die Extension `iso21090-codedString` mit
    einem Alpha-2-Code nach ISO 3166 — eine Verschärfung auf Warnungsebene
    (eine reine Zeichenkette oder ein Alpha-3-Code erfüllt sie nicht mehr).
  * `MII_PR_Person_PatientPseudonymisiert`: dieselbe Änderung an
    `pat-cnt-2or3-char`.
  * `MII_PR_Fall_KontaktGesundheitseinrichtung`: `hospitalization.admitSource`
    1..1 → 0..1; der Slice `location:Bett` heißt jetzt
    `location:Bettenstellplatz`; neue Invariante `mii-enc-8` (Warnung: ein
    abgeschlossener ambulanter Kontakt braucht `period.start`). Im
    veröffentlichten Snapshot ist das Binding von `physicalType` an den Slices
    `location:Station`, `location:Zimmer` und `location:Bettenstellplatz` jetzt
    example (Core-ValueSet) statt extensible (MII-ValueSet); das Differential
    ist unverändert, die Änderung stammt also aus der Snapshot-Erzeugung in
    Basis, Validatoren arbeiten aber mit dem Snapshot.
    `location.physicalType` selbst bleibt extensible.

  Canonicals, Namen und Status der drei Profile bleiben gleich, ebenso die
  Verweise aus `MII_PR_Dokument_Dokument` (`subject`, `context.encounter`).
* **Neue transitive Abhängigkeiten vom BfArM-ZTS** — über Basis 2027.0.0
  braucht das Laden dieses Pakets mit seinen Abhängigkeiten zusätzlich
  `kbv.all.terminology.allergyintolerance` 1.0.0 und
  `bfarm.terminologien.icdo3` 2019.0.0. Beide gibt es nur über den Zentralen
  Terminologieserver des BfArM (<https://terminologien.bfarm.de>) nach Annahme
  seiner Downloadbedingungen, nicht über Paket-Registries oder Simplifier, und
  sie dürfen nicht weitergegeben werden (siehe [Downloads](downloads.html))
* **Profil unter IG Publisher 3** — das Differential von
  `MII_PR_Dokument_Dokument` nennt die Einschränkungen der Slices von
  `type.coding`, `category.coding` und `content` (`system` und `code` 1..1
  Must Support, Binding von `format`, Elementtexte) jetzt ausdrücklich, weil
  IG Publisher 3 sie nicht mehr in die Slices überträgt; der Snapshot behält
  die Einschränkungen der Vorversion
  ([#100](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/100))
* **Elementbeschreibungen** — die Verpflichtungsgrade in den
  Elementbeschreibungen von `MII_PR_Dokument_Dokument` passen zur
  Kardinalität; Kardinalitäten, Must-Support-Kennzeichen und Bindings sind
  unverändert
  ([#79](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/79))
* **NLP-Beispiel** — die vier Dokumente sind als KDL AD010116
  „Verlegungsbericht“ (Version 2026.0.0) codiert statt als AD010110 mit dem
  Text „Durchgangsarztbericht“; `context.event` ist E250 „stationäre
  Verlegung“ statt E234; Vor- und Nachname der Patientin sind nicht mehr
  vertauscht; der Abteilungskontakt hat `serviceType` 3600
  „Intensivmedizin“ statt 0900 „Rheumatologie“. Das Originaldokument trägt
  die Überschrift „Verlegungsbericht“
  ([#101](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/101),
  [#102](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/102))
* **Abweichungen vom Informationsmodell** — die Tabelle auf der Seite
  [Logische Modelle](logical-models.html) nennt zu jeder Abweichung die
  Entscheidung; die Startseite beschreibt das Herkunftsprojekt
  ([#112](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/112))
* **Deutsch ist Standardsprache** — der Leitfaden ist deutschsprachig,
  Englisch ist die Übersetzung, wie es die KDS-Governance (Version 4.0,
  Abschnitt 4.4) vorsieht. Von `2027.0.0-ballot.rc2` bis `2027.0.0-ballot.2`
  war Englisch Standardsprache; bis `2027.0.0-ballot.rc1` war der Leitfaden
  nur deutsch
  ([#52](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/52),
  [#119](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/119)).
  Die Seitenadressen bleiben gleich; Browser, deren Sprache weder Deutsch
  noch Englisch ist, landen auf der deutschen Fassung;
  `ImplementationGuide.language` ist `de`
* **Veröffentlichung** — gebaut mit IG Publisher 3.0.11 und dem IG-Template
  `ig-template-mii-kds` 1.4.2
  ([#100](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/100),
  [#104](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/104),
  [#105](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/105),
  [#109](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/109))

#### Entfernt

* **ISO-3166-1-Fragment** — das CodeSystem `iso3166-1-fragment`, eine
  Teilkopie von ISO 3166-1 unter der fremden Canonical `urn:iso:std:iso:3166`,
  ist nicht mehr im Paket. Auf SU-TermServ stand sie neben dem echten
  ISO 3166 und störte die Prüfung der `jurisdiction` anderer Module. Die
  Fragmente für ISO 3166-2 und UN M49 bleiben vorerst
  ([#80](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/pull/80))

#### Behoben

* **Englische Texte der Ressourcen** — die englischen Seiten von logischem
  Modell, CodeSystem und Extension zeigen englische Definitionen, das
  ExampleScenario der NLP-Pipeline trägt englische Texte im Paket. Seit
  `2027.0.0-ballot.rc2`, der ersten Fassung mit englischen Seiten, standen
  dort die deutschen Texte
* **Sprachangabe der deutschen Seiten** — die deutschen Fassungen von
  `2027.0.0-ballot.rc2` bis `2027.0.0-ballot.2` nannten auf der Seite
  Übersetzungsinformationen und im Abschnitt zu rc2 Deutsch als
  Standardsprache; Standardsprache war in diesen Versionen Englisch

#### Bekannte Probleme

* **Herkunftsprojekt** — das Attribut ist beim NSG eingereicht, der
  Beschluss steht aus. Entscheidet das NSG anders, ändert ein Folgerelease den
  Slice `meta.tag:herkunftsprojekt` oder nimmt ihn zurück; das wäre ein
  Breaking Change
  ([#75](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/75))
* **eventCodeList** — wo die DICOM-ValueSets CID 29 und CID 4 nicht
  auflösbar sind (etwa auf tx.fhir.de), melden die beiden NLP-Beispiele mit
  `context.event` je einen Fehler, E250 liege nicht in der IHE XDS
  eventCodeList; SU-TermServ und tx.fhir.org lösen beide ValueSets auf. Die
  Ablösung von `de.ihe-d.terminology` durch das Paket `ihe-de.iti.xds-vs`
  steht aus
  ([#33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33))
* **Annotationen im NLP-Beispiel** — das Archiv `Annotat.zip` des annotierten
  Dokuments annotiert den Klartext vor der Deidentifizierung, nicht
  `De-ID.txt`, auf das Metadaten und Beispielszenario verweisen. Das betrifft
  auch `2027.0.0-ballot.2`
  ([#103](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/103))

### Version 2027.0.0-ballot.2

**Datum** 2026-09-14 · **Status** Ballot-Release (Zyklus 2027)

Neubau von `2027.0.0-ballot` gegen die **veröffentlichten** Ballot-Pakete der
Module Meta und Basis. Das vorherige Release war auf deren
Release-Kandidaten gepinnt — zum Zeitpunkt seiner Vorbereitung die jeweils
neuesten Versionen; beide Module haben ihr finales Ballot am 10.09.2026
veröffentlicht.

* **Abhängigkeiten** — `kerndatensatz.meta` und `kerndatensatz.base` wechseln
  von ihren Release-Kandidaten (`2027.0.0-ballot.rc3` bzw.
  `2027.0.0-ballot.rc1`) auf `2027.0.0-ballot`.
* **Keine Änderung an den Artefakten dieses Moduls.** Jede von diesem Modul
  referenzierte Ressource ist in den veröffentlichten Paketen bis auf ihre
  eigene Versionsangabe identisch: die drei `SearchParameter`-Definitionen, auf
  die das CapabilityStatement verweist, sowie die Profile `Patient`,
  `PatientPseudonymisiert` und `KontaktGesundheitseinrichtung`, die die
  Beispiele verwenden. Aus keiner der beiden Abhängigkeiten wurde etwas
  entfernt.
* **Löst ab**: `2027.0.0-ballot`, das auflösbar bleibt. Für das Ballot ist
  diese Version zu verwenden.

> **Known Issue**: 2 Validierungsfehler bei Beispielen mit `context.event`
> (eventCodeList-Expansion, Upstream-Bug in `de.ihe-d.terminology 3.0.1`) —
> siehe
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

### Version 2027.0.0-ballot

**Datum** 2026-09-13 · **Status** Ballot-Release (Zyklus 2027)

Das Ballot-Release des Zyklus 2027. Inhaltlich der Stand des
Release-Kandidaten 2, der in der Paket-Registry veröffentlicht und ohne
Änderungswünsche geprüft wurde; diese Version löst beide Kandidaten ab und ist
die für das Ballot maßgebliche.

* **Keine Änderungen an den Artefakten** gegenüber `2027.0.0-ballot.rc2` —
  Profil, Extension, Terminologien, logisches Modell, CapabilityStatement und
  Beispiele sind identisch. Es unterscheiden sich nur die
  Versionsbezeichnungen, der Publikationsdeskriptor und diese
  Änderungshistorie.
* **Löst ab**: `2027.0.0-ballot.rc1` und `2027.0.0-ballot.rc2`. Beide bleiben in
  der Paket-Registry auflösbar; für das Ballot ist keiner von beiden zu
  verwenden.

> **Known Issue**: 2 Validierungsfehler bei Beispielen mit `context.event`
> (eventCodeList-Expansion, Upstream-Bug in `de.ihe-d.terminology 3.0.1`) —
> siehe
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

### Version 2027.0.0-ballot.rc2

**Datum** 2026-09-08 · **Status** Ballot-Release-Kandidat 2 (Zyklus 2027)

Zweiter Kandidat der Ballot-Version 2027 — inhaltlich der Stand von rc1 nach der
Migration des Leitfadens von Simplifier auf den HL7 IG Publisher (MII-KDS-Modul-
Template v0.13.1, deutsch als Standardsprache, englische Übersetzung). Keine
Änderungen an Profil, Extension, Terminologien oder logischem Modell; die
Paketinhalte ändern sich durch Übersetzungs-Extensions (`.po`), die
SNOMED-CT-Lizenzhinweise auf den vier SNOMED-ValueSets, das korrigierte
`supportedProfile` und die Suchparameter-Verweise des CapabilityStatements auf
das Meta-Modul.

* **Leitfaden neu gebaut mit dem IG Publisher** — Seitenstruktur des Templates,
  Artefakte inline gerendert (Profil, Extension, ValueSets, CodeSystem,
  Mapping), Tabellen aus dem Paket generiert, Beispielszenario der NLP-Pipeline
  auf der Beispielseite, Suchparameter mit Beispielaufrufen.
* **Abhängigkeiten** — `kerndatensatz.base` 2027.0.0-ballot.rc1,
  `kerndatensatz.meta` 2027.0.0-ballot.rc3.
* **CapabilityStatement** — `supportedProfile` verweist auf das Dokument-Profil
  (rc1: auf die eigene Metadaten-URL); die drei modulspezifischen Suchparameter
  verweisen auf die SearchParameter-Definitionen des Meta-Moduls.
* **Beispiele** — Kontaktebene der Encounter-Beispiele mit System
  `http://fhir.de/CodeSystem/Kontaktebene`; Titel und Beschreibungen für alle
  Beispielinstanzen; ExampleScenario der NLP-Pipeline.
* **Qualitätssicherung** — Fehler und Warnungen des Publishers bereinigt bzw.
  begründet unterdrückt (siehe `input/ignoreWarnings.txt`); bekannte,
  extern verursachte Fehler: siehe Known Issue unten.

### Version 2027.0.0-ballot.rc1

**Datum** 01.09.2026 (Veröffentlichungsdatum des Leitfadens; das RC-Paket
wurde am 28.08.2026 in der Paket-Registry veröffentlicht)

#### Hinzugefügt

* **Neue Abhängigkeit ISiK Stufe 6** (`de.gematik.isik 6.0.0`); aktualisierte
  Abhängigkeiten `de.basisprofil.r4 1.6.0`, `hl7.terminology.r4 7.1.0`;
  `hl7.fhir.uv.extensions.r4 5.2.0` jetzt explizit deklariert
* Werkzeug-/Qualitätssicherung: `advisor.json` für die Validator-Pipeline
  ergänzt, Quality-Control-Regeln aktualisiert

#### Geändert

* **NLP-Pipeline-Beispiele überarbeitet** (die Extension
  `MII_EX_Dokument_NLP_Processing_Status` selbst ist bereits seit 2026.0.1
  enthalten und inhaltlich unverändert): neues Beispiel
  `AmandaAlzheimerKlartextDokument` als Klartext-Extraktionsschritt;
  Original-Dokument nun als DOCX
  (`application/vnd.…wordprocessingml.document`) statt `text/plain`;
  Verarbeitungsstatus-Codes entlang der Pipeline korrigiert
  (`annotated`/`preprocessed`/`surrogated` gemäß Illustration statt pauschal
  `deid`); `transforms`-Verkettung der Pipeline-Schritte aktualisiert
* **SNOMED-CT-Versions-Pinning** gemäß MII Terminology Version Policy: alle
  SNOMED-CT-Includes (ValueSets Typ, Kategorie, Einrichtungsart, Fachgebiet)
  referenzieren die International Edition
  `http://snomed.info/sct/900000000000207008/version/20260701`

#### Behoben

* **CodeSystem NLP Processing Status**: Definition des Konzepts `surrogated`
  präzisiert; Titel des CodeSystems korrigiert („MII CS Dokument …" statt
  fälschlich „MII VS Dokument …")
* **Logisches Modell `MII_LM_Dokument`** wird nun mit dem Package ausgeliefert
  (Status `draft` → `active`; war bislang durch den Package-Build-Filter
  ausgeschlossen)

Profil `MII_PR_Dokument_Dokument`, Extension und CapabilityStatement sind
gegenüber 2026.0.1 inhaltlich unverändert.

> **Known Issue**: 2 Validierungsfehler bei Beispielen mit `context.event`
> (eventCodeList-Expansion, Upstream-Bug in `de.ihe-d.terminology 3.0.1`) —
> siehe
> [Issue #33](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/issues/33)
{: .ig-highlight .ig-highlight-grey}

---

### Version 2026.0.1

**Datum** 11.03.2026

#### Geändert

* Ändert Abhängigkeiten von MII KDS Fall/Person zu MII KDS Basis
* Update Abhängigkeiten und Beschreibungen auf MII KDS Modulversion 2026

#### Behoben

* Korrigiert falschen Display-Name bei Beispielen für Einrichtungskontakt

---

### Version 2026.0.0

**Datum** 10.12.2025

#### Hinzugefügt

* Initiales Release des MII KDS-Moduls Dokument
