RuleSet: SupportResource(resource, expectation)
* rest.resource[+].type = #{resource}
* rest.resource[=].extension[0].url = $cps-exp
* rest.resource[=].extension[0].valueCode = {expectation}

RuleSet: Profile(profile, expectation)
* rest.resource[=].profile[+] = "{profile}"
* rest.resource[=].profile[=].extension[0].url = $cps-exp
* rest.resource[=].profile[=].extension[0].valueCode = {expectation}

RuleSet: SupportProfile(profile, expectation)
* rest.resource[=].supportedProfile[+] = "{profile}"
* rest.resource[=].supportedProfile[=].extension[0].url = $cps-exp
* rest.resource[=].supportedProfile[=].extension[0].valueCode = {expectation}

RuleSet: SupportInteraction(interaction, expectation)
* rest.resource[=].interaction[+].code = {interaction}
* rest.resource[=].interaction[=].extension[0].url = $cps-exp
* rest.resource[=].interaction[=].extension[0].valueCode = {expectation}

RuleSet: SupportSearchParam(name, canonical, type, expectation)
* rest.resource[=].searchParam[+].name = "{name}"
* rest.resource[=].searchParam[=].definition = "{canonical}"
* rest.resource[=].searchParam[=].type = {type}
* rest.resource[=].searchParam[=].extension[0].url = $cps-exp
* rest.resource[=].searchParam[=].extension[0].valueCode = {expectation}

RuleSet: Description(path, short, definition)
* {path} ^short = "{short}"
* {path} ^definition = "{definition}"

RuleSet: DescriptionIntl(path, language, short, definition)
* insert Translation({path} ^short, {language}, {short})
* insert Translation({path} ^definition, {language}, {definition})

RuleSet: CommentedDescription(path, short, definition, comment)
* {path} ^short = "{short}"
* {path} ^definition = "{definition}"
* {path} ^comment = "{comment}"

RuleSet: CommentedDescriptionIntl(path, language, short, definition, comment)
* insert Translation({path} ^short, {language}, {short})
* insert Translation({path} ^definition, {language}, {definition})
* insert Translation({path} ^comment, {language}, {comment})

RuleSet: Translation(path, language, translation)
* {path}.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* {path}.extension[=].extension[0].url = "lang"
* {path}.extension[=].extension[0].valueCode = #{language}
* {path}.extension[=].extension[1].url = "content"
* {path}.extension[=].extension[1].valueString = "{translation}"

// Texts of the child elements of DocumentReference.content in MII_PR_Dokument_Dokument, inserted
// there for content and for each of its slices (see the comment above the content slices in
// input/fsh/profiles/mii-pr-dokument-dokument.fsh).
RuleSet: DokumentContentTexts(path)
* insert Description({path}.attachment, Zugang zum Dokument, Zugang zum Dokument.)
* insert DescriptionIntl({path}.attachment, en, Access to the document, Access to the document)
* insert CommentedDescription({path}.attachment.data, Dokument als Binärdaten, Dokument als Binärdaten [Base64]. Die Angabe ist verpflichtend [MUST] für Textausleitungen nach extern und wenn `url` nicht angegeben ist; zusammen mit `url` ist sie nicht zulässig [MUST NOT]., Typisch: Nutzung bei Datentransfer)
* insert CommentedDescriptionIntl({path}.attachment.data, en, Document as binary data [Base64], Document as binary data [Base64] [MUST] for external transfer and when `url` is not present; it SHALL NOT be combined with `url` [MUST NOT]., Typically: Use for data transfer)
* insert CommentedDescription({path}.attachment.url, Verweis auf den lokalen Ablageort des Dokumentes, Verweis auf den lokalen Ablageort des Dokumentes. Die Angabe ist verpflichtend [MUST]\, wenn `data` nicht angegeben ist; zusammen mit `data` ist sie nicht zulässig [MUST NOT]., Typisch: Lokal auflösbare URL)
* insert CommentedDescriptionIntl({path}.attachment.url, en, Link to the local location where the document is kept, Link to the local location where the document is kept [MUST]\\, when `data` is not present; it SHALL NOT be combined with `data` [MUST NOT]., Typically: Local resolvable URL)
* insert CommentedDescription({path}.attachment.contentType, MIME-Typ des Dokumenteninhalts, MIME-Typ des Dokumenteninhalts. Die Angabe ist dringend empfohlen [SHOULD]., Typisch: `text/plain`)
* insert CommentedDescriptionIntl({path}.attachment.contentType, en, MIME type of the document content, MIME type of the document content [SHOULD]., Typically: `text/plain`)
* insert CommentedDescription({path}.attachment.language, Verwendete Sprache in dem Dokument, Verwendete Sprache in dem Dokument. Die Angabe ist dringend empfohlen [SHOULD]., Empfohlen: 5-stellige Angabe. Typisch: `de-DE`)
* insert CommentedDescriptionIntl({path}.attachment.language, en, Used language in the document, Used language in the document [SHOULD]., Recommended: 5-digit entry Typically: `de-DE`)
* insert CommentedDescription({path}.attachment.creation, Datum der Erstellung des Dokumentes, Datum der Erstellung des Dokumentes. Die Angabe ist dringend empfohlen [SHOULD]., Bezogen auf letzte Änderung gemäß MII_EX_Dokument_NLP_Processing_Status)
* insert CommentedDescriptionIntl({path}.attachment.creation, en, Date of the creation of the document, Date of the creation of the document [SHOULD]., Related to the last change regarding MII_EX_Dokument_NLP_Processing_Status)
* insert CommentedDescription({path}.format, Komplexe Formatangabe, Formatangabe\, die über den MIME-Typ hinausgehen, Beinhaltet ValueSets von IHE Deutschland und International)
* insert CommentedDescriptionIntl({path}.format, en, Complex format specification, More complex format specification than the MIME type, Contains ValueSets of IHE Germany and International)
