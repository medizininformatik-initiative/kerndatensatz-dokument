<!-- markdownlint-disable MD041 -->
<!-- English translation of the German default page input/pagecontent/code-systems.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->
<!-- Split from the former terminology.md per the TF-KDS-agreed menu structure (one
     page per artifact type). The IG Publisher lists the CodeSystems on the
     artifact pages automatically; this page carries the MII notes on them.
     The prose of the Simplifier page "Terminologien" (MIIIGModulDokument/
     TechnischeImplementierung/Terminologien) is carried over here; the
     Simplifier render directives are replaced by embedded fragments and by
     links to the artifact pages the IG Publisher generates. The sections on the
     defined and the used ValueSets live on the value-sets.md page. -->

This page describes the CodeSystems of the **Dokument** module. The ValueSets
built on them are described on the [Value Sets](value-sets.html) page.

> **Important:** CodeSystem resources of external terminologies (e.g. ICD-10-GM,
> OPS, SNOMED CT) are **not** published in this module; they are obtained from the
> central KDS terminology service (SU-TermServ):
> [https://mii-termserv.de/](https://mii-termserv.de/).
{: .ig-highlight .ig-highlight-blue}

The following sections describe the CodeSystems defined in this module; license information on external terminologies is held by the respective publishers (see [Copyright and License](index.html#copyright-and-license)).

---

The CodeSystems defined in this module, read from the package at build time (description in the resource's source language):

{% sql {
 "query" : "select distinct c.Name, r.Web, c.Status, c.Description from CodeSystemList c join Resources r on r.Key = c.ResourceKey where c.ViewType = 1 and (c.Url like 'https://www.medizininformatik-initiative.de/fhir/ext/modul-dokument/%' or c.Url = 'https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt') order by c.Name",
 "class" : "grid sql-table",
 "columns" : [
  { "title" : "CodeSystem", "type" : "link", "source" : "Name", "target" : "Web" },
  { "title" : "Status", "type" : "text", "source" : "Status" },
  { "title" : "Description", "type" : "markdown", "source" : "Description" }
 ]
} %}

### Classification of NLP processing results

The concepts of the CodeSystem
[MII CS Dokument NLP Processing Status](CodeSystem-mii-cs-dokument-nlp-processing-status.html)
are shown below; the corresponding ValueSet is
[MII VS Dokument NLP Processing Status](ValueSet-mii-vs-dokument-nlp-processing-status.html)
(see also the extension
[NLP Processing Status](StructureDefinition-mii-ex-dokument-nlp-processing-status.html)).

{% include CodeSystem-mii-cs-dokument-nlp-processing-status-content-en.xhtml %}

### Origin projects

The CodeSystem
[MII CS Meta Herkunftsprojekt](CodeSystem-mii-cs-meta-herkunftsprojekt.html)
lists projects in which resources are created or prepared, whichever initiative
funds them. The profile uses it to name the origin project of a document (see
[Origin project](implementer-guidance.html#origin-project)); the corresponding
ValueSet is
[MII VS Dokument Herkunftsprojekt](ValueSet-mii-vs-dokument-herkunftsprojekt.html).

- **Scope.** The list starts with the cross-consortium projects that the website
  of the Medical Informatics Initiative listed under "Use Cases und Projekte" on
  9 December 2026. Consortia, consortium-specific use cases and junior research
  groups are not included. Further projects, also of other initiatives, are
  added with a new version; a code stays valid after its project has ended.
- **Codes.** A code is the project acronym in upper case, with the letters A–Z,
  the digits 0–9 and the hyphen only. The display is the current spelling of the
  project name, and the definition is the official project title.
- **Stable codes.** A code stays the same when its project is renamed, enters a
  new funding phase or moves to another initiative, so documents tagged before
  the change are still found with the same code. Earlier and other short names
  are kept as designations, for example *MiHUBx*, the name of *MiHUB* until
  2025. A follow-up project that is listed as a project of its own beside its
  predecessor gets a code of its own, for example *INTERPOLAR* after *POLAR_MI*.
- **Home.** The CodeSystem is defined in this module for now and is meant to move
  to the Meta module. Maintenance and move are agreed with the Taskforce
  Metadaten; the move follows after the joint KDS release 2027. It already
  carries its future canonical URL
  (`https://www.medizininformatik-initiative.de/fhir/modul-meta/CodeSystem/mii-cs-meta-herkunftsprojekt`),
  so that the system of stored tags does not change at the move. This module's
  copy is removed when the Meta module publishes the CodeSystem.

{% include CodeSystem-mii-cs-meta-herkunftsprojekt-content-en.xhtml %}

The ValueSets defined in this module, and those used from other specifications,
are described on the [Value Sets](value-sets.html) page.
