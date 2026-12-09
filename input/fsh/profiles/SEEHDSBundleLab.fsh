Profile: SEEHDSBundleLab
Parent: $BundleEuLab
Id: SEEHDSBundleLab
Title: "SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome)"
Description: """
  Ett provsvar som FHIR-dokument (Bundle av typen document), ett per `laboratoryOrderOutcome` i
  GetLaboratoryOrderOutcome (v4.2, 4.1 och 3.1). Ärver HL7 Europe Laboratory Report (Bundle-eu-lab),
  som EURIDICE anger som innehålls-IG för provsvar i dokumentspåret (MHD).

  Dokumentet hämtas med MHD ITI-68 via [SEEHDSDocumentReferenceLab](StructureDefinition-SEEHDSDocumentReferenceLab.html),
  se [SEEHDSDocumentAccessProvider](CapabilityStatement-SEEHDSDocumentAccessProvider.html).
"""

* identifier MS
* identifier ^short = "Dokumentinstansens id – samma som DocumentReference.masterIdentifier"
* identifier ^comment = "Rekommendation: urn:uuid som härleds från header.sourceSystemId, header.record.id och header.record.timestamp, så att samma version av svaret alltid får samma id och en ny version ett nytt id."

* timestamp MS
* timestamp ^short = "När dokumentet sattes samman av API:et"

* entry[composition].resource only SEEHDSCompositionLab
* entry[diagnosticReport].resource only SEEHDSDiagnosticReportLab
* entry[patient].resource only SEEHDSPatient
* entry[observation].resource only SEEHDSObservationLab
* entry[organization].resource only SEEHDSOrganization
* entry[practitionerRole].resource only SEEHDSPractitionerRole
* entry[provenance].resource only SEEHDSProvenance
* entry[provenance] ^short = "Normalt tom: Provenance ligger i metadataskiktet och hämtas med DocumentReference (_revinclude=Provenance:target)"
