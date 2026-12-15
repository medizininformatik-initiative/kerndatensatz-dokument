# Security policy

This repository holds the FHIR Implementation Guide of the MII core data set
module Dokument and the tooling that builds and publishes it. It processes no
patient data; all examples are fictitious.

## Reporting a vulnerability

Report a vulnerability privately: open the **Security** tab of this repository
and choose **Report a vulnerability**. Do not open a public issue for a
security problem.

If you cannot use GitHub, write to the coordination office; it forwards the
report to the module team:

- until 2026-12-31: Koordinationsstelle der Medizininformatik-Initiative,
  TMF e.V., Charlottenstr. 42, 10117 Berlin,
  <info@medizininformatik-initiative.de>
- from 2027-01-01: NUM-Koordinierungsstelle, Charité – Universitätsmedizin
  Berlin, Luisenstraße 13, 10117 Berlin,
  <forschungsnetzwerk-unimedizin@charite.de>

## Scope

In scope are, in particular:

- the workflows in `.github/workflows/`, for example injection through
  untrusted inputs, excessive token permissions or unpinned actions;
- the scripts in `scripts/` and the dev container in `.devcontainer/`;
- supply-chain problems in the pinned tools and dependencies (SUSHI, IG
  Publisher, GitHub Actions, FHIR packages).

Report a vulnerability in the IG Publisher, SUSHI or the MII IG template to
that project. Problems in the specification itself (profiles, value sets,
pages) go to the issue tracker, unless a public report would put data at risk.

## What to expect

- The module team acknowledges a report within 14 days.
- Coordinated disclosure: please keep the report private until a fix or a
  mitigation is available.
