{% comment %}
Notes file of StructureDefinition-mii-lm-dokument (German default page).
The base template (fhir2.base.template, layout-profile.html via
fragment-notes.html; logical models use the profile layout) renders it below
the structure tabs. It lists the constraints this logical model defines
itself, like the "Constraints" section of a FHIR core resource page.

Module-level preview: drop this file and its English twin
input/translations/en/intro-notes/StructureDefinition-mii-lm-dokument-notes.md
once ig-template-mii-kds renders the list for every profile and logical model.
Fixed fragment name, empty-fragment test and heading replace: see
input/intro-notes/StructureDefinition-mii-pr-dokument-dokument-notes.md.
{% endcomment %}{% capture mii_invs %}{% include StructureDefinition-mii-lm-dokument-inv-diff-de.xhtml %}{% endcapture %}{% unless mii_invs.size <= 218 %}
### Constraints (Invarianten) {#invs}

Invarianten, die dieses logische Modell selbst festlegt. Die geerbten Regeln
stehen im Reiter Snapshot-Tabelle.

<div class="mii-invs">
{{ mii_invs | replace: "<h4>Constraints</h4>", "" }}
</div>
{% endunless %}
