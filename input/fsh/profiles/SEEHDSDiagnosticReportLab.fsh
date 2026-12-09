Profile: SEEHDSDiagnosticReportLab
Parent: $DiagnosticReportEuLab
Id: SEEHDSDiagnosticReportLab
Title: "SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome)"
Description: """
  Profil för laboratorieresultat mappat från RIVTA-tjänstekontraktet GetLaboratoryOrderOutcome
  (clinicalprocess:healthcond:actoutcome v4.2, 4.1 och 3.1).

  Ärver HL7 Europe Laboratory Report (DiagnosticReport-eu-lab), som är innehålls-IG för provsvar
  i EURIDICE. Ett provsvar är ett dokument ([SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html))
  och DiagnosticReport pekar alltid på dokumentets Composition. Samma DiagnosticReport kan också
  hämtas som resurs, se [Dokumentspåret](mapping-getlaboratoryorderoutcome.html#dokumentsparet).
"""

* extension[DiagnosticReportCompositionR5] MS
* extension[DiagnosticReportCompositionR5].value[x] only Reference(SEEHDSCompositionLab)
* extension[DiagnosticReportCompositionR5] ^short = "Provsvarsdokumentets Composition (SEEHDSCompositionLab)"

// PDL-001: approvedForPatient = false → meta.security v3-ActCode#NOPAT
* insert PdlNoPat

* subject only Reference(SEEHDSPatient)
* subject MS
* subject ^short = "Patient (header.accessControlHeader.patientId – JoL-header)"

* meta.source MS
* meta.source ^short = "Källsystem HSA-id (header.sourceSystemId) – https://tjanstekatalogen.inera.se/Endpoint/{hsaId} (GENERAL-005)"

* performer only Reference(SEEHDSPractitionerRole or SEEHDSOrganization)
// EU Core-slicen organization tillåter bara Organization
* performer[organization] only Reference(SEEHDSOrganization)
* performer MS
* performer ^short = "Ansvarig laboratorium/personal (header.author.orgUnit)"

* issued MS
* issued ^short = "Svarstidpunkt (header.record.timestamp)"

* status 1..1 MS
* status ^short = "Svarstatus – härledd (inget statusfält i TKBn)"

* category 1..* MS
* category ^short = "Laboratoriekategori"

* code 1..1 MS
* code ^short = "LOINC 11502-2 Laboratory report och beställningstypen (laboratoryOrderOutcome.body.type)"
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains reportType 1..1 MS
* code.coding[reportType] = $LOINC#11502-2
* code.coding[reportType] ^short = "Alltid LOINC 11502-2, samma kodning som Composition.type (EU Lab dr-comp-type)"

* effectiveDateTime MS
* effectiveDateTime ^short = "Kliniskt relevant tidpunkt (härledd; specimen.timestamp → Specimen.collection.collectedDateTime)"

* result MS
* result only Reference(SEEHDSObservationLab)
* result ^short = "Enskilda analysresultat (groupOfAnalyses.analysis)"

* conclusion MS
* conclusion ^short = "Beställningsinformation/fritext (laboratoryOrderOutcome.body.text)"

* specimen MS
* specimen ^short = "Provmaterial (groupOfAnalyses.analysis.specimen) – Specimen-eu-lab"

* identifier MS
* identifier ^short = "Journaluppgiftens id (header.record.id) samt beställnings-id och laboratoriets id. header.record.id ska vara samma som Composition.identifier (EU Lab dr-comp-identifier)"
