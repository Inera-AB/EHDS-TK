Profile: SEEHDSCompositionLab
Parent: $CompositionEuLab
Id: SEEHDSCompositionLab
Title: "SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome)"
Description: """
  Composition för ett provsvar som dokument, ett per `laboratoryOrderOutcome` i
  GetLaboratoryOrderOutcome (v4.2, 4.1 och 3.1). Ärver HL7 Europe Laboratory Report
  (Composition-eu-lab) och är första posten i [SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html).

  Signeringen (`header.signature` i 4.2 och 4.1, `legalAuthenticator` i 3.1) anges i
  `attester[legalAuthenticator]`, som är dokumentets standardelement för juridisk signering.
"""

// PDL-001: approvedForPatient = false → meta.security v3-ActCode#NOPAT
* insert PdlNoPat

* identifier 1..1 MS
* identifier ^short = "Journaluppgiftens id (header.record.id; documentId i 3.1) – samma som DiagnosticReport.identifier[record]"

* status MS
* status ^short = "final, preliminary eller amended – härleds från DiagnosticReport.status"
* status ^comment = "DiagnosticReport.status final → final; registered, partial och preliminary → preliminary; amended och corrected → amended; cancelled och entered-in-error → entered-in-error."

* type = $LOINC#11502-2
* type MS
* type ^short = "Alltid LOINC 11502-2 Laboratory report (samma kodning som DiagnosticReport.code[reportType])"

* subject only Reference(SEEHDSPatient)
* subject MS
* subject ^short = "Patient (header.accessControlHeader.patientId) – samma som DiagnosticReport.subject"

* date MS
* date ^short = "Journaluppgiftens tidpunkt (header.record.timestamp; documentTime i 3.1) – samma som DiagnosticReport.issued"

* author only Reference(SEEHDSPractitionerRole or SEEHDSOrganization)
* author MS
* author ^short = "Ansvarig person (header.author) som PractitionerRole; saknas den: vårdenheten (accessControlHeader.accountableCareUnit) som Organization"

* title MS
* title ^short = "\"Provsvar\" följt av beställningstypens klartext (body.type.displayName)"

* custodian only Reference(SEEHDSOrganization)
* custodian MS
* custodian ^short = "Vårdgivaren (accessControlHeader.accountableCareGiver) – samma som Provenance.agent[custodian]"

* attester[legalAuthenticator] MS
* attester[legalAuthenticator] ^short = "Signering (header.signature; legalAuthenticator i 3.1)"
* attester[legalAuthenticator].time MS
* attester[legalAuthenticator].time ^short = "Signeringstidpunkt (header.signature.timestamp; legalAuthenticator.signatureTime i 3.1)"
* attester[legalAuthenticator].party only Reference(SEEHDSPractitionerRole)
* attester[legalAuthenticator].party MS
* attester[legalAuthenticator].party ^short = "Signatären (header.signature.id, .name, .byRole och .orgUnit) som PractitionerRole"

* section MS
* section ^short = "En sektion per groupOfAnalyses (4.2 och 4.1) eller en sektion för hela svaret (3.1)"
* section.title MS
* section.title ^short = "groupOfAnalyses.name; annars beställningstypens klartext"
* section.code MS
* section.code ^short = "groupOfAnalyses.code; annars studietyp enligt EU Lab (t.ex. LOINC 18719-5 Chemistry studies för klinisk kemi)"
* section.text MS
* section.text ^short = "Genererat narrativ för analyserna i sektionen"
* section.entry MS
* section.entry only Reference(SEEHDSObservationLab or SEEHDSDiagnosticReportLab)
* section.entry ^short = "Analyserna i gruppen (SEEHDSObservationLab)"
