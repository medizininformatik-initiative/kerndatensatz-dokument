<!-- markdownlint-disable MD041 -->
<!-- English translation of the German default page input/pagecontent/profiles.md.
     Keep structure, headings and links 1:1 with the source; translate only the text. -->

This page lists the FHIR profiles of the **Dokument** module. The module's
extensions are listed on the [Extensions](extensions.html) page.

The module defines one profile:
[MII PR Dokument Dokument](StructureDefinition-mii-pr-dokument-dokument.html)
(`MII_PR_Dokument_Dokument`), based on the `DocumentReference` resource. The
technical detail views — structure, differential, XML and JSON — are generated
by the IG Publisher on the artifact page; the underlying dataset is described on
the [Logical Models](logical-models.html) page.

### Profile MII PR Dokument Dokument

The module defines one profile: [MII PR Dokument Dokument](StructureDefinition-mii-pr-dokument-dokument.html) on `DocumentReference` — "clinical document with its metadata". The domain notes, the mapping to the logical dataset and the examples are on the artifact page; the structure is rendered here directly (the profile's XML and JSON are embedded only on the artifact page because of their size).

<div class="structure-tabs">
  <ul class="nav nav-tabs" role="tablist">
    <li class="active" role="presentation"><a href="#pr-diff" data-toggle="tab" role="tab">Differential</a></li>
    <li role="presentation"><a href="#pr-snap" data-toggle="tab" role="tab">Structure (snapshot)</a></li>
  </ul>
  <div class="tab-content">
    <div class="tab-pane active" id="pr-diff" role="tabpanel">
      {% include StructureDefinition-mii-pr-dokument-dokument-diff-en.xhtml %}
    </div>
    <div class="tab-pane" id="pr-snap" role="tabpanel">
      {% include StructureDefinition-mii-pr-dokument-dokument-snapshot-en.xhtml %}
    </div>
  </div>
</div>

#### Profile constraints

Invariants the profile defines itself. The rules inherited from the base resource
are listed on the [artifact page](StructureDefinition-mii-pr-dokument-dokument.html#constraints).

{% capture mii_invs %}{% include StructureDefinition-mii-pr-dokument-dokument-inv-diff-en.xhtml %}{% endcapture %}
<div class="mii-invs">
{{ mii_invs | replace: "<h4>Constraints</h4>", "" }}
</div>
