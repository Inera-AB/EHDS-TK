// External code systems
Alias: $SCT           = http://snomed.info/sct
Alias: $LOINC         = http://loinc.org
// ICD-10-SE: kanonisk url i Ineras terminologitjänst, samma som i Inera core (ConditionDiagnosisInera)
Alias: $ICD10SE       = https://terminologitjansten.inera.se/inera-kodverksforvaltning/kodverk/icd-10-se
Alias: $v3-NullFlavor = http://terminology.hl7.org/CodeSystem/v3-NullFlavor
Alias: $v3-ActCode    = http://terminology.hl7.org/CodeSystem/v3-ActCode
Alias: $obs-category  = http://terminology.hl7.org/CodeSystem/observation-category
Alias: $condition-category = http://terminology.hl7.org/CodeSystem/condition-category
Alias: $DAR = http://hl7.org/fhir/StructureDefinition/data-absent-reason

// Swedish identifiers
Alias: $personnummer           = http://electronichealth.se/identifier/personnummer
Alias: $samordningsnummer      = http://electronichealth.se/identifier/samordningsnummer
Alias: $nationelltReservnummer = http://electronichealth.se/identifier/nationelltReservnummer

// HSA-id systems
Alias: $hsaid-se   = urn:oid:1.2.752.29.4.19

// HL7 Europe Core (hl7.fhir.eu.base 2.0.1) – basprofiler för EURIDICE (hl7.fhir.eu.health-data-api)
Alias: $PatientEuCore              = http://hl7.eu/fhir/base/StructureDefinition/patient-eu-core
Alias: $ConditionEuCore            = http://hl7.eu/fhir/base/StructureDefinition/condition-eu-core
Alias: $AllergyIntoleranceEuCore   = http://hl7.eu/fhir/base/StructureDefinition/allergyIntolerance-eu-core
Alias: $MedicationStatementEuCore  = http://hl7.eu/fhir/base/StructureDefinition/medicationStatement-eu-core
Alias: $ImmunizationEuCore         = http://hl7.eu/fhir/base/StructureDefinition/immunization-eu-core
Alias: $MedicalTestResultEuCore    = http://hl7.eu/fhir/base/StructureDefinition/medicalTestResult-eu-core
Alias: $DiagnosticReportEuCore     = http://hl7.eu/fhir/base/StructureDefinition/diagnosticReport-eu-core
Alias: $FlagEuCore                 = http://hl7.eu/fhir/base/StructureDefinition/flag-patient-eu-core
Alias: $CompositionEuCore          = http://hl7.eu/fhir/base/StructureDefinition/composition-eu-core
Alias: $OrganizationEuCore         = http://hl7.eu/fhir/base/StructureDefinition/organization-eu-core
Alias: $PractitionerRoleEuCore     = http://hl7.eu/fhir/base/StructureDefinition/practitionerRole-eu-core

// Kodsystem för identifierartyper (svenska basprofiler)
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203

// FHIR extensions
Alias: $patient-birthPlace = http://hl7.org/fhir/StructureDefinition/patient-birthPlace

// IHE Basic Audit Log Patterns (BALP)
Alias: $BALP-PatientQuery = https://profiles.ihe.net/ITI/BALP/StructureDefinition/IHE.BasicAudit.PatientQuery
Alias: $BALP-PatientRead  = https://profiles.ihe.net/ITI/BALP/StructureDefinition/IHE.BasicAudit.PatientRead
Alias: $v3-ParticipationType = http://terminology.hl7.org/CodeSystem/v3-ParticipationType
Alias: $v3-ActReason         = http://terminology.hl7.org/CodeSystem/v3-ActReason

// HL7 Europe Laboratory Report (hl7.fhir.eu.laboratory 2.1.0) – innehålls-IG för provsvar i EURIDICE:s dokumentspår
Alias: $BundleEuLab            = http://hl7.eu/fhir/laboratory/StructureDefinition/Bundle-eu-lab
Alias: $CompositionEuLab       = http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab
Alias: $DiagnosticReportEuLab  = http://hl7.eu/fhir/laboratory/StructureDefinition/DiagnosticReport-eu-lab
Alias: $ObservationEuLab       = http://hl7.eu/fhir/laboratory/StructureDefinition/Observation-resultslab-eu-lab
Alias: $SpecimenEuLab          = http://hl7.eu/fhir/laboratory/StructureDefinition/Specimen-eu-lab
Alias: $ServiceRequestEuLab    = http://hl7.eu/fhir/laboratory/StructureDefinition/ServiceRequest-eu-lab
Alias: $DiagnosticReportCompositionR5 = http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition

// EURIDICE dokumentspår (MHD)
Alias: $EehrxfMhdDocumentReference = http://hl7.eu/fhir/health-data-api/StructureDefinition/EehrxfMhdDocumentReference
Alias: $eehrxf-priority-category   = http://hl7.eu/fhir/health-data-api/CodeSystem/eehrxf-document-priority-category-cs
