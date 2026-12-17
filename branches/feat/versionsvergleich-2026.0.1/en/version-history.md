# Versioning - MII IG Dokument v2027.0.0-rc.1

## Versioning

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

### Version scheme

The **Dokument** module follows the KDS calendar-versioning (CalVer) scheme in a SemVer-compatible numeric form:

* format **`YYYY.MINOR.PATCH[-label]`** — the current version is `2027.0.0-rc.1`;
* **`YYYY`** — the year in which the guide applies and is intended to be used; it takes the place of the major version;
* **`MINOR`** — incremented for non-breaking additions and refinements;
* **`PATCH`** — incremented for corrections and bug fixes;
* **`label`** — optional pre-release or build label, e.g. `draft`, `ballot` or `cibuild`.

### Comparing versions

Stable releases can be compared by reading the numeric components as SemVer-style `<major>.<minor>.<patch>`, with the calendar year as the major component: `2026.1.0` is newer than `2026.0.3`. Labels denote pre-release or build status; no ordering is inferred among labels.

### Artifact versions

All released FHIR artifacts in the package carry the same version as the guide and its package. An artifact may therefore receive a new version on release even when the artifact itself did not change. The computable metadata that declares the version algorithm, the versioning policy, the package source and the manifest parameters is described on the [Metadata Overview](metadata.md) page.

### Release process

Releases follow the [Module Release Workflow](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Module-Release-Workflow): the version is raised in the release branch, the changelog entry is written, the validation workflows run on the release pull request, and the release is tagged after the merge. The changes of each released version are recorded in the [Changelog](changes.md).

### Version comparison

The IG Publisher can add a **machine-generated version comparison** to the published guide. It complements the changelog: the changelog explains **why** and **what to do**, the comparison shows **exactly what changed**. This guide does not include one so far: the comparison requires the guide's publication history (`package-list.json`) at its canonical URL, and the MII website does not serve that file there; only the guide's publication site on GitHub Pages does.

**Where it lives.** The report is part of the published site itself: `comparison-v<previous>/index.html` next to the guide's pages, linked from the QA report. The index lists the compared artifact pairs; each pair links a detail page with three views — the **difference** analysis (what changed element by element), the **union** (everything either version allows) and the **intersection** (only what both versions allow).

**How it is generated.** The IG Publisher's previous-version comparator loads the previous release's package, pairs every profile, value set and code system with its counterpart by canonical URL, compares the pairs, and renders the report into the build output — so it publishes with the site, with no extra deployment step. It is enabled by the `version-comparison` parameter — an official IG Publisher parameter from the [ig-parameters registry](https://hl7.org/fhir/tools/en/CodeSystem-ig-parameters.html), passed through `sushi-config.yaml`. It has two prerequisites: a publication history at the canonical URL, and a loadable previous package. This module sets `version-comparison: "2026.0.1"`, the last final release; the publisher loads that package from the FHIR registry. The MII website does not serve the publication history at the canonical URL yet. Until it does, no comparison report is produced, and the QA page notes that the comparison was not possible. The value `n/a` is the documented way to switch the comparison off.

**Switching it off.** The repository variable `ENABLE_VERSION_COMPARISON=false` switches the publisher's comparison off in every build workflow of this module: the build then sets `version-comparison: n/a`, even when the parameter is missing from `sushi-config.yaml`.

