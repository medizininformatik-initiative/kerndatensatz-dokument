{% comment %}
Notes file of StructureDefinition-mii-pr-dokument-dokument (German default page).
The base template (fhir2.base.template, layout-profile.html via
fragment-notes.html) renders it below the structure tabs. It lists the
constraints this profile defines itself, like the "Constraints" section of a
FHIR core resource page (e.g. http://hl7.org/fhir/R4/patient.html#invs).

Module-level preview: drop this file and its English twin
input/translations/en/intro-notes/StructureDefinition-mii-pr-dokument-dokument-notes.md
once ig-template-mii-kds renders the list for every profile.

The fragment name is fixed per language because the IG Publisher does not
substitute its [id] and [langsuffix] placeholders in notes files; it writes
the fragment as _includes/StructureDefinition-<id>-inv-diff-<lang>.xhtml. A missing include
fails the whole Jekyll run, so rename the fragment together with the profile.
218 is the empty-table threshold of layout-profile.html (whose capture also
counts whitespace); a tight capture of an empty fragment stays below it;
the replace drops the fragment's own untranslated heading.
{% endcomment %}{% capture mii_invs %}{% include StructureDefinition-mii-pr-dokument-dokument-inv-diff-de.xhtml %}{% endcapture %}{% unless mii_invs.size <= 218 %}
### Constraints (Invarianten) {#invs}

Invarianten, die dieses Profil selbst festlegt. Die geerbten Regeln stehen in
den Reitern Schlüsselelemente-Tabelle und Snapshot-Tabelle.

<div class="mii-invs">
{{ mii_invs | replace: "<h4>Constraints</h4>", "" }}
</div>
{% endunless %}
