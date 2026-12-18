# Recipe: add UML diagrams and other images

**Goal.** Add a diagram that explains your module's structure, in a way that is
still maintainable in five years.

**Prerequisites.** PlantUML for `.puml` sources, and Graphviz (`dot`) for `.dot`
sources and for PlantUML's class and use-case diagrams. The dev container has
Graphviz, but not PlantUML.

## Where files go

```text
input/images-source/<name>.puml   # the EDITABLE source (or <name>.dot) — commit this
input/images/<name>.svg           # the rendered image the pages reference — commit this too
```

The build does not render these sources: render the SVG by hand, into
`input/images/` only, and commit it together with the source. Keep the source in
the repository: HL7's
[IG best-practice guidance](https://build.fhir.org/ig/FHIR/ig-guidance/best-practice.html)
asks that a diagram's source be checked in and its tool be free or widely used,
so that the picture can still be changed after its author has moved on.

## Steps

1. Write the source, e.g. `input/images-source/Informationsmodell.puml`.
2. Render it as SVG to `input/images/Informationsmodell.svg`. Do this again after
   every change to the source.
3. Reference the rendered image from a page:

   ```markdown
   [![UML diagram of the information model for the Dokument module](Informationsmodell.svg)](Informationsmodell.svg)
   ```

4. Always write a meaningful `alt` text — it is what screen readers and search
   engines get, and the checklist expects it.
5. Reference the same image from the German mirror page; images are shared, only
   the surrounding prose is translated.
6. Build and check the page.

## Choosing what to draw

- **UML class diagram** — the module's information model and how its parts relate.
  Best on `uml-diagrams.md`.
- **Sequence diagram** — an interaction over time (a query, a submission flow).
  Best on the guidance page describing that flow.
- Prefer **one diagram that answers a question** over several decorative ones.

## Expected result

The diagram shows in both language versions, its source is in
`input/images-source/`, and the alt text describes it.

## Common errors & fixes

| Symptom | Cause | Fix |
| --- | --- | --- |
| Image missing in the built IG | Referenced from `images-source/` instead of `images/`, or the file name differs | Reference the rendered file in `input/images/` |
| The page still shows the old diagram | The source changed, but the SVG was not rendered again | Render the source to `input/images/` and commit the SVG |
| Image looks fine locally, broken on `/de/` | An absolute or `../`-relative path | Use the plain file name — the publisher resolves it per language folder |
| Licence concern | The image embeds third-party material | Only add images you may redistribute under the IG's CC-BY-4.0 |
