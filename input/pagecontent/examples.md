This page lists example instances defined in this Implementation Guide.

Examples demonstrate how the profiles should be populated in practice. Authors should provide at least one example per profile, covering the most common use cases.

### Provenance

| Example | Profile | Description |
|---------|---------|-------------|
| [SEEHDSProvenanceExample](Provenance-SEEHDSProvenanceExample.html) | [SEEHDSProvenance](StructureDefinition-SEEHDSProvenance.html) | Provenance med agenterna custodian och author. |

### Provsvar (GetLaboratoryOrderOutcome)

| Example | Profile | Description |
|---------|---------|-------------|
| [SEEHDSBundleLabExample](Bundle-SEEHDSBundleLabExample.html) | [SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html) | Provsvar med två analyser som dokument, med Composition, DiagnosticReport, Observation, Specimen, Patient, Organization och PractitionerRole. |
| [SEEHDSDocumentReferenceLabExample](DocumentReference-SEEHDSDocumentReferenceLabExample.html) | [SEEHDSDocumentReferenceLab](StructureDefinition-SEEHDSDocumentReferenceLab.html) | Dokumentets metadata, som MHD ITI-67 returnerar. |
| [SEEHDSProvenanceLabExample](Provenance-SEEHDSProvenanceLabExample.html) | [SEEHDSProvenance](StructureDefinition-SEEHDSProvenance.html) | Informationsägarskap för provsvaret, kopplat till DocumentReference. |

---

> **Guidance for authors:** Provide realistic but anonymised examples. Ensure each example validates against its stated profile. Use `meta.profile` to declare conformance explicitly.
