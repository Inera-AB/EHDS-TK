# Profiles - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Profiles

Denna sida listar alla FHIR-profiler definierade i denna IG, grupperade per FHIR-grupp. Se [Mappings](mappings.md) för hur respektive profil relaterar till RIVTA-tjänstekontrakten.

Profilerna ärver HL7 Europe Core där en EU Core-profil finns, annars FHIR-basresursen, så att de är en giltig profilering av EURIDICE. De heter `SEEHDS…` med `Id` lika med namnet, enligt de svenska basprofilernas konvention. Se [Vad IG:n utlovar](index.md#loften).

Kraven på API:et anges i [SEEHDSResourceAccessProvider](CapabilityStatement-SEEHDSResourceAccessProvider.md), som utgår från EURIDICE:s Resource Access Provider, och för dokument i [SEEHDSDocumentAccessProvider](CapabilityStatement-SEEHDSDocumentAccessProvider.md), som utgår från EURIDICE:s Document Access Provider (MHD).

-------

### Gemensamma profiler

| | | |
| :--- | :--- | :--- |
| [SEEHDSPatient](StructureDefinition-SEEHDSPatient.md) | EU Core Patient (patient-eu-core) | Patient med identifierarslicar enligt SEBasePatient (personnummer, samordningsnummer, nationelltReservnummer). Skapas utifrån patientId, se GENERAL-006. |
| [SEEHDSPractitionerRole](StructureDefinition-SEEHDSPractitionerRole.md) | EU Core PractitionerRole (practitionerRole-eu-core) | Personal i uppdrag; identifier-slice`hsaid`enligt SEBasePractitionerRole. Används som logisk referens. |
| [SEEHDSOrganization](StructureDefinition-SEEHDSOrganization.md) | EU Core Organization (organization-eu-core) | Organisationsenhet; identifier-slice`hsaid`enligt SEBaseOrganization samt SMI-id. |
| [SEEHDSProvenance](StructureDefinition-SEEHDSProvenance.md) | Provenance | Provenance med två agenter som skiljs åt på`agent.type`: custodian (vårdgivare, yttre Sparr) och author, där`who`är den ansvariga personen och`onBehalfOf`den informationsägande vårdenheten (inre Sparr). Vårdgivare och vårdenhet anges med HSA-id. Se GENERAL-003. |

-------

### Patientöversikt

| | | |
| :--- | :--- | :--- |
| [SEEHDSConditionDiagnosis](StructureDefinition-SEEHDSConditionDiagnosis.md) | EU Core Condition (condition-eu-core) | GetDiagnosis |
| [SEEHDSAllergyIntolerance](StructureDefinition-SEEHDSAllergyIntolerance.md) | EU Core AllergyIntolerance (allergyIntolerance-eu-core) | GetAlertInformation (allergi/överkänslighet) |
| [SEEHDSFlag](StructureDefinition-SEEHDSFlag.md) | EU Core Flag: Patient (flag-patient-eu-core) | GetAlertInformation (varning) |
| [SEEHDSMedicationStatement](StructureDefinition-SEEHDSMedicationStatement.md) | EU Core MedicationStatement (medicationStatement-eu-core) | GetMedicationHistory |
| [SEEHDSImmunization](StructureDefinition-SEEHDSImmunization.md) | EU Core Immunization (immunization-eu-core) | GetVaccinationHistory |
| [SEEHDSConditionFunctional](StructureDefinition-SEEHDSConditionFunctional.md) | EU Core Condition (condition-eu-core) | GetFunctionalStatus |
| [SEEHDSObservationMaternity](StructureDefinition-SEEHDSObservationMaternity.md) | Observation | GetMaternityMedicalHistory |
| [SEEHDSCarePlan](StructureDefinition-SEEHDSCarePlan.md) | CarePlan | GetCarePlans |
| [SEEHDSEncounter](StructureDefinition-SEEHDSEncounter.md) | Encounter | GetCareContacts |
| [SEEHDSDocumentReference](StructureDefinition-SEEHDSDocumentReference.md) | DocumentReference | GetCareDocumentation |
| [SEEHDSCompositionCareDocumentation](StructureDefinition-SEEHDSCompositionCareDocumentation.md) | EU Core Composition (composition-eu-core) | GetCareDocumentation – valfri strukturerad representation av DocBook ([DocBook-mappning](guidance-docbook-narrative.md)) |

-------

### Laboratorie och diagnostik

| | | |
| :--- | :--- | :--- |
| [SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.md) | EU Lab Bundle (Bundle-eu-lab) | GetLaboratoryOrderOutcome – provsvaret som dokument |
| [SEEHDSCompositionLab](StructureDefinition-SEEHDSCompositionLab.md) | EU Lab Composition (Composition-eu-lab) | GetLaboratoryOrderOutcome – dokumentets Composition, med signeringen i`attester` |
| [SEEHDSDiagnosticReportLab](StructureDefinition-SEEHDSDiagnosticReportLab.md) | EU Lab DiagnosticReport (DiagnosticReport-eu-lab) | GetLaboratoryOrderOutcome |
| [SEEHDSObservationLab](StructureDefinition-SEEHDSObservationLab.md) | EU Lab Observation (Observation-resultslab-eu-lab) | GetLaboratoryOrderOutcome |
| [SEEHDSDocumentReferenceLab](StructureDefinition-SEEHDSDocumentReferenceLab.md) | EURIDICE EehrxfMhdDocumentReference (IHE MHD Minimal) | GetLaboratoryOrderOutcome – dokumentets metadata (MHD ITI-67) |

Provsvar följer EURIDICE:s dokumentspår, se [Dokumentspåret](mapping-getlaboratoryorderoutcome.md#dokumentsparet).

-------

### Bilddiagnostik

| | | |
| :--- | :--- | :--- |
| [SEEHDSImagingStudy](StructureDefinition-SEEHDSImagingStudy.md) | ImagingStudy | GetImagingOutcome |
| [SEEHDSDiagnosticReportImaging](StructureDefinition-SEEHDSDiagnosticReportImaging.md) | EU Core DiagnosticReport (diagnosticReport-eu-core) | GetImagingOutcome |

-------

### Remiss och process

| | | |
| :--- | :--- | :--- |
| [SEEHDSServiceRequestReferral](StructureDefinition-SEEHDSServiceRequestReferral.md) | ServiceRequest | GetReferralOutcome |
| [SEEHDSDiagnosticReportReferral](StructureDefinition-SEEHDSDiagnosticReportReferral.md) | EU Core DiagnosticReport (diagnosticReport-eu-core) | GetReferralOutcome |
| [SEEHDSTask](StructureDefinition-SEEHDSTask.md) | Task | GetRequestActivities |

-------

### Tillväxtkurva barn

| | | |
| :--- | :--- | :--- |
| [SEEHDSObservationGrowth](StructureDefinition-SEEHDSObservationGrowth.md) | SEEHDSObservationBase (Observation) | GetObservations |

-------

### Logg

| | | |
| :--- | :--- | :--- |
| [SEEHDSAuditEventReadAccessLog](StructureDefinition-SEEHDSAuditEventReadAccessLog.md) | AuditEvent | GetAccessLogForPatient – läsning av åtkomstloggar |
| [SEEHDSAuditEventPatientQuery](StructureDefinition-SEEHDSAuditEventPatientQuery.md) | IHE BALP PatientQuery | Loggpost som skapas vid sökning/träfflista i API:et ([Auditloggning](mapping-getaccesslogforpatient.md)) |
| [SEEHDSAuditEventPatientRead](StructureDefinition-SEEHDSAuditEventPatientRead.md) | IHE BALP PatientRead | Loggpost som skapas vid innehållshämtning i API:et ([Auditloggning](mapping-getaccesslogforpatient.md)) |

