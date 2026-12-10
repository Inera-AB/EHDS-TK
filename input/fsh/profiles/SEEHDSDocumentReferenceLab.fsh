Profile: SEEHDSDocumentReferenceLab
Parent: $EehrxfMhdDocumentReference
Id: SEEHDSDocumentReferenceLab
Title: "SE EHDS DocumentReference – Provsvarsdokument (MHD)"
Description: """
  Metadata för ett provsvarsdokument ([SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html))
  i EURIDICE:s dokumentspår. Ärver EURIDICE:s EehrxfMhdDocumentReference (IHE MHD Minimal).
  Söks med MHD ITI-67 och pekar på dokumentet, som hämtas med ITI-68.

  Lagkrav och säkerhet (PDL) hålls i metadataskiktet: vårdgivaren i `custodian`,
  `approvedForPatient` i `meta.security`, och informationsägande vårdenhet i Provenance.
"""

// PDL-001: approvedForPatient = false → meta.security v3-ActCode#NOPAT
* insert PdlNoPat

* masterIdentifier 1..1 MS
* masterIdentifier ^short = "Dokumentets id – samma som Bundle.identifier"

* identifier MS
* identifier ^short = "Journaluppgiftens id (header.record.id) – samma som Composition.identifier"

* status = #current
* status MS

* type 1..1 MS
* type = $LOINC#11502-2
* type ^short = "Alltid LOINC 11502-2 Laboratory report (EURIDICE eehrxf-document-type-laboratory-report-vs)"

* category 1..1 MS
* category = $eehrxf-priority-category#Laboratory-Reports
* category ^short = "EHDS prioriterad kategori: Laboratory-Reports (som i EURIDICE:s exempel)"

* subject only Reference(SEEHDSPatient)
* subject MS
* subject ^short = "Patient (header.accessControlHeader.patientId)"

* date MS
* date ^short = "Journaluppgiftens tidpunkt (header.record.timestamp) – samma som Composition.date"

* author only Reference(SEEHDSPractitionerRole or SEEHDSOrganization)
* author MS
* author ^short = "Samma som Composition.author"

* authenticator only Reference(SEEHDSPractitionerRole)
* authenticator MS
* authenticator ^short = "Signatären – samma som Composition.attester[legalAuthenticator].party"

* custodian only Reference(SEEHDSOrganization)
* custodian MS
* custodian ^short = "Vårdgivaren (accessControlHeader.accountableCareGiver)"

* content 1..1 MS
* content.attachment.contentType 1..1 MS
* content.attachment.contentType ^short = "application/fhir+json eller application/fhir+xml"
* content.attachment.url 1..1 MS
* content.attachment.url ^short = "Url till dokumentet (Bundle) för ITI-68"
* content.format MS
* content.format ^short = "Innehållsformat: urn:ietf:rfc:3986#http://hl7.eu/fhir/laboratory/StructureDefinition/Bundle-eu-lab, som i EURIDICE:s exempel"
* content.format ^comment = "Inte fast i profilen: FHIR-validatorn underkänner i dag koden mot IHE:s formatcode-värdemängd, också i EURIDICE:s eget exempel. Se version-history.md (0.13.0)."

* context.period MS
* context.period ^short = "Provtagningstid (tidigaste och senaste specimen.timestamp) – samma som DiagnosticReport.effective[x]"
* context.related MS
* context.related ^short = "DiagnosticReport för svaret, så att dokumentet och resursen kan kopplas ihop"
