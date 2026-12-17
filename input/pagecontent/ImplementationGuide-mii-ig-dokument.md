<!-- markdownlint-disable MD041 -->
<!-- Default-language page (English, EN-first). German translation:
     input/translations/de/pagecontent/ImplementationGuide-mii-ig-dokument.md — keep
     both files in step. It is the intro for the ImplementationGuide RESOURCE
     page — the artifact page the IG Publisher generates for the IG resource
     itself (ImplementationGuide-<id>.html). Without this file the page renders
     bare: no dependency table, no cross-version analysis, no copyright
     statements. Ported from kerndatensatz-basis
     input/pagecontent/ImplementationGuide-mii-ig-base.md and adapted.
     FILE NAME CARRIES THE IG ID: like the IG-level .po catalogue, this file and
     its German translation must be RENAMED to your concrete IG id when you
     create a module (bootstrap step, completed) — the pages: entry in
     sushi-config.yaml references it by that name. The template repo's CI
     self-check renames all three automatically for the preview. -->
This ImplementationGuide resource defines the technical details of this
publication, including dependencies and publishing parameters.

- [XML](../ImplementationGuide-mii-ig-dokument.xml)
- [JSON](../ImplementationGuide-mii-ig-dokument.json)

### Cross Version Analysis

{% include cross-version-analysis-en.xhtml %}

### IG Dependencies

This IG contains the following dependencies on other IGs.

{% include dependency-table-en.xhtml %}

> **Where the versions come from.** Every package in the table is pinned
> directly in
> [`sushi-config.yaml`](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/blob/main/sushi-config.yaml)
> (`dependencies:`) — including `hl7.terminology.r4` (THO) and
> `hl7.fhir.uv.extensions.r4`, and those two deliberately so: the IG
> Publisher's
> [automatic-packages rule](https://build.fhir.org/ig/FHIR/ig-guidance/versions.html#automatic-packages)
> consults only this guide's **own** dependency list, so without a direct pin
> every build would silently inject the latest THO/extensions release — a
> version pinned by the MII meta package alone cannot control the build
> (verified in the publisher source at the pinned release). A weekly check
> warns when these two pins drift from what the pinned meta package ships,
> and the exact versions a concrete build used are recorded in its
> `qa-versions.json` output.
{: .ig-highlight .ig-highlight-grey}

### Global Profiles

This IG declares the following global profiles — profiles that apply to every
instance of their resource type exchanged under this guide. An empty table
means this module declares none.

{% include globals-table-en.xhtml %}

### Copyrights

{% include ip-statements-en.xhtml %}

### IG Parameter Settings and Expansion Parameters

Expansion parameters are query parameters that can be passed to a `ValueSet`
`$expand` operation to control how the ValueSet is expanded — that is, how the
full list of codes is generated from the ValueSet definition. The
[IG Parameters](https://hl7.org/fhir/tools/en/CodeSystem-ig-parameters.html)
used for this IG are declared in
[`sushi-config.yaml`](https://github.com/medizininformatik-initiative/kerndatensatz-dokument/blob/main/sushi-config.yaml)
(`parameters:`). This guide additionally pins its expansion parameters through
a CRMI manifest: the resource
[`Parameters/mii-param-dokument-manifest`](Parameters-mii-param-dokument-manifest.html)
(SNOMED CT German Edition `20261115`), linked via
`cqf-expansionParameters` and made known to the publisher through
`path-expansion-params` / `pin-manifest`. The
[Metadata Overview](metadata.html) page has the details.

{% include expansion-params-en.xhtml %}
