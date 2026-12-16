{% comment %}
English translation of the German default page
input/intro-notes/StructureDefinition-mii-pr-dokument-dokument-notes.md.
Notes file of StructureDefinition-mii-pr-dokument-dokument: lists the
constraints this profile defines itself, below the structure tabs. The comment
in the German file explains the fixed fragment name, the 218-character
empty-fragment test and the heading replace; keep both files in step.
{% endcomment %}{% capture mii_invs %}{% include StructureDefinition-mii-pr-dokument-dokument-inv-diff-en.xhtml %}{% endcapture %}{% unless mii_invs.size <= 218 %}
### Constraints {#invs}

Constraints this profile defines itself. The inherited rules are shown on the
Key Elements Table and Snapshot Table tabs.

<div class="mii-invs">
{{ mii_invs | replace: "<h4>Constraints</h4>", "" }}
</div>
{% endunless %}
