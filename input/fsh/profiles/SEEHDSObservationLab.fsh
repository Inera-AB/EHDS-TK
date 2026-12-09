Profile: SEEHDSObservationLab
Parent: $ObservationEuLab
Id: SEEHDSObservationLab
Title: "SE EHDS Observation – Laboratoriesvar (GetLaboratoryOrderOutcome)"
Description: "Profil för enskilda laboratorieresultat/analyser mappat från GetLaboratoryOrderOutcome. Ärver HL7 Europe Laboratory Report (Observation-resultslab-eu-lab). Används i kombination med SEEHDSDiagnosticReportLab, både i provsvarsdokumentet och som resurs."

// PDL-001: approvedForPatient = false → meta.security v3-ActCode#NOPAT
* insert PdlNoPat

* subject only Reference(SEEHDSPatient)
* subject MS
* subject ^short = "Patient (header.accessControlHeader.patientId)"

* status 1..1 MS
* status ^short = "Analysstatus (groupOfAnalyses.analysis.status)"

* category[laboratory] 1..1 MS
* category[laboratory] ^short = "Alltid laboratory (laboratoriesvar från GetLaboratoryOrderOutcome)"
* code 1..1 MS
* code ^short = "Analyskod (groupOfAnalyses.analysis.code – NPU/LOINC)"

* effective[x] MS
* effective[x] ^short = "Analystidpunkt (groupOfAnalyses.analysis.timestamp)"

* value[x] MS
* value[x] ^short = "Analysresultat (groupOfAnalyses.analysis.result.value – AnyValueType, se LAB-001)"

* interpretation MS
* interpretation ^short = "Tolkning av resultat (groupOfAnalyses.analysis.result.interpretation)"

* referenceRange MS
* referenceRange ^short = "Referensintervall (groupOfAnalyses.analysis.result.reference)"

* note MS
* note ^short = "Analyskommentar (groupOfAnalyses.analysis.comment)"

* performer 1..* MS
* performer only Reference(SEEHDSPractitionerRole or SEEHDSOrganization)
* performer ^short = "Utförare (groupOfAnalyses.analysis.result.performerSignature). Saknas den: laboratoriets enhet (header.author.orgUnit) som Organization – EU Lab kräver performer"

* extension[accredited] MS
* extension[accredited] ^short = "Ackrediterad analys (groupOfAnalyses.analysis.accredited)"

* specimen MS
* specimen ^short = "Prov (groupOfAnalyses.analysis.specimen) – Specimen-eu-lab"
