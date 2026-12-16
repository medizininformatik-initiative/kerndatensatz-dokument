# Downloads - MII IG Dokument v2027.0.0-ballot.2

## Downloads

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

This page links the downloadable artifacts of the **Dokument** module.

### Package file

The package file is an NPM-format FHIR package used by most FHIR tooling. It contains all value sets, profiles, extensions and the list of pages and URLs of this guide, as defined by this version. It **SHOULD** be the first choice whenever implementation artifacts are generated, because it carries all rules that make the profiles valid. Implementers still need to know the specification content and the applicable profiles to build a conformant implementation — see the FHIR documentation on [validating profiles and resources](http://hl7.org/fhir/R4/validation.html).

* [Package (compressed folder)](../package.tgz)

Loading this package together with its dependencies (for example in a validator) also needs `kbv.all.terminology.allergyintolerance` 1.0.0 and `bfarm.terminologien.icdo3` 2019.0.0. They come in through the base module (`de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0) and are available only from the BfArM central terminology server ([terminologien.bfarm.de](https://terminologien.bfarm.de)), after accepting its download conditions; package registries and Simplifier do not carry them. The download conditions do not allow passing the packages on.

### Downloadable copy of this guide

A downloadable copy of the rendered guide, for hosting locally:

* [Downloadable copy (compressed folder)](../full-ig.zip)

### Examples

All examples of this guide:

* [XML (compressed folder)](../examples.xml.zip)
* [JSON (compressed folder)](../examples.json.zip)

### Consolidated CSV and Excel representations of the profiles

The profile information of the whole guide in a single CSV or Excel file — useful for testers and analysts who want to review element properties across profiles in one table:

* [CSV (compressed folder)](../csvs.zip)
* [Excel (compressed folder)](../excels.zip)

### Schematrons

* [Schematrons (compressed folder)](../schematrons.zip)

### ImplementationGuide resource

The `ImplementationGuide` resource carries the technical details of this publication, including its dependencies and publication parameters. It is documented on the [MII ImplementationGuide Resource](ImplementationGuide-mii-ig-dokument.md) page.

* [XML](../ImplementationGuide-mii-ig-dokument.xml)
* [JSON](../ImplementationGuide-mii-ig-dokument.json)

### Package registry

The FHIR package is additionally published in the Simplifier package registry: [`de.medizininformatikinitiative.kerndatensatz.dokument`](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.dokument).

