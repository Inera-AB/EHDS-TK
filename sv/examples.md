# Examples - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Examples

This page lists example instances defined in this Implementation Guide.

Examples demonstrate how the profiles should be populated in practice. Authors should provide at least one example per profile, covering the most common use cases.

### Provenance

| | | |
| :--- | :--- | :--- |
| [SEEHDSProvenanceExample](Provenance-SEEHDSProvenanceExample.md) | [SEEHDSProvenance](StructureDefinition-SEEHDSProvenance.md) | Provenance med agenterna custodian och author. |

### Provsvar (GetLaboratoryOrderOutcome)

| | | |
| :--- | :--- | :--- |
| [SEEHDSBundleLabExample](Bundle-SEEHDSBundleLabExample.md) | [SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.md) | Provsvar med två analyser som dokument, med Composition, DiagnosticReport, Observation, Specimen, Patient, Organization och PractitionerRole. |
| [SEEHDSDocumentReferenceLabExample](DocumentReference-SEEHDSDocumentReferenceLabExample.md) | [SEEHDSDocumentReferenceLab](StructureDefinition-SEEHDSDocumentReferenceLab.md) | Dokumentets metadata, som MHD ITI-67 returnerar. |
| [SEEHDSProvenanceLabExample](Provenance-SEEHDSProvenanceLabExample.md) | [SEEHDSProvenance](StructureDefinition-SEEHDSProvenance.md) | Informationsägarskap för provsvaret, kopplat till DocumentReference. |

-------

> **Guidance for authors:** Provide realistic but anonymised examples. Ensure each example validates against its stated profile. Use `meta.profile` to declare conformance explicitly.

