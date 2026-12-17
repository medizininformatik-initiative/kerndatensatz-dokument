# `input/fsh/rulesets/` — shared `RuleSet:` library

<!-- Ported from kerndatensatz-basis (main), input/fsh/rulesets/ — file names and
     RuleSet names kept 1:1 so an MII module reads the same way everywhere. -->

Every MII KDS module repeats the same metadata on every conformance resource:
the CalVer version, the publisher, the licence, the CRMI profile claims and
knowledge capabilities, the approval date, the artifact topic and the
contributor list. Writing that out
per artifact is how modules drift apart.

[kerndatensatz-basis](https://github.com/medizininformatik-initiative/kerndatensatz-basis)
solves it with a small library of `RuleSet:` definitions that every profile,
extension, value set, code system and example `insert`s. This module carries the
same library, with basis's module-specific literals replaced by this module's
values.

## What is here

This directory holds the RuleSets ported from basis. Apart from `SnomedLicense`
none of them is inserted in this module yet: they stay here, in step with
basis, for when the module adopts them. The module's own RuleSets (version,
status, publisher, headers, meta, CapabilityStatement rules, translations)
live in [`../common/`](../common/) and are the ones its artifacts insert.

| File | RuleSets | Intended for (as in basis) |
|---|---|---|
| `crmi.fsh` | `CRMIShareable…`/`CRMIPublishable…`/`CRMIComputable…`, `CRMIKnowledgeCapabilities…`, `CRMIVersionPolicyStrict…`, `CRMIApprovalDate…`, `CRMIArtifactTopic…`, `CRMIArtifactContributors…`, `CRMIArtifactUsage…`, `CRMICopyrightLabel…` | every conformance resource |
| `license.fsh` | `SnomedLicense` | any artifact that uses SNOMED CT codes |
| `license-terms.fsh` | `LicenseCodeableCCBY40`, `LicenseCodeableCCBY40Instance`, `LicenseCodeableCC0` | every conformance resource |
| `meta-profile.fsh` | `MetaProfile(canonical)` | examples — pins `meta.profile` to `<canonical>|<version>` |
| `test-data-label.fsh` | `TestDataLabel` | **every** example instance |
| `extension-context.fsh` | `ExtensionContext(path)` | Extension definitions |

| File in `../common/` | RuleSets |
|---|---|
| `Version.fsh` | `Version`, `PR_CS_VS_Version` |
| `Status.fsh` | `Status` |
| `Publisher.fsh` | `Publisher`, `SP_Publisher` |
| `Header.fsh` | `Header`, `PR_Header`, `EX_Header`, `CS_Header`, `VS_Header`, `LM_Header` |
| `Meta.fsh` | `Meta`, `CS_VS_Meta`, `CS_Meta`, `VS_Meta`, `EX_Meta`, `LM_Meta` |
| `rulesets.fsh` | `SupportResource`, `Profile`, `SupportProfile`, `SupportInteraction`, `SupportSearchParam` (CapabilityStatement), `Description…`, `CommentedDescription…`, `Translation(path, language, translation)`, `DokumentContentTexts` |

## The two flavours: `^` vs. no `^`

FSH addresses a resource's own metadata differently depending on how the
resource is declared:

- **Caret paths (`^extension`, `^meta`)** — for resources declared with a FSH
  keyword: `Profile:`, `Extension:`, `Logical:`, `ValueSet:`, `CodeSystem:`.
- **Instance paths (`extension`, `meta`)** — for resources declared as
  `Instance:` … `InstanceOf:`, e.g. CapabilityStatements, Parameters, examples.

That is why most RuleSets come in pairs — `CRMIApprovalDate` (caret) and
`CRMIApprovalDateInstance` (instance). Pick the one matching the declaration
form, otherwise SUSHI reports an unknown-path error.

## Module literals

The template's `{{...}}` placeholders are filled in this module. The literals
that change with a release (those in `crmi.fsh` and `meta-profile.fsh` reach an
artifact only once the RuleSet is inserted; keep them in step anyway):

| Literal | Where |
|---|---|
| `2027.0.0` | `../common/Version.fsh`, `meta-profile.fsh` (and `sushi-config.yaml`, `qc/custom.rules.yaml`) |
| `2026` | `crmi.fsh` (`artifact-copyrightLabel`) |
| `office@medizininformatik-initiative.de` | `crmi.fsh` (`artifact-author`) |
| approval date | `sushi-config.yaml` (`resource-approvalDate`); `CRMIApprovalDate(<date>)` is not inserted in this module |

See [`docs/release.md`](../../../docs/release.md), step 2, for the full list of
places a release touches.
