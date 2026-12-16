{% comment %}
English translation of the German default page
input/intro-notes/StructureDefinition-mii-lm-dokument-notes.md.
Notes file of StructureDefinition-mii-lm-dokument: lists the constraints this
logical model defines itself, below the structure tabs. Keep both files in
step; the German file and
input/intro-notes/StructureDefinition-mii-pr-dokument-dokument-notes.md
explain the fixed fragment name, the empty-fragment test and the heading
replace.
{% endcomment %}{% capture mii_invs %}{% include StructureDefinition-mii-lm-dokument-inv-diff-en.xhtml %}{% endcapture %}{% unless mii_invs.size <= 218 %}
### Constraints {#invs}

Constraints this logical model defines itself. The inherited rules are shown
on the Snapshot Table tab.

<div class="mii-invs">
{{ mii_invs | replace: "<h4>Constraints</h4>", "" }}
</div>
{% endunless %}
