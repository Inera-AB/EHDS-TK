Instance: SEEHDSDocumentAccessProvider
InstanceOf: CapabilityStatement
Usage: #definition
Title: "SE EHDS Document Access Provider"
Description: """
  Krav på ett FHIR-API som tillhandahåller dokument från RIVTA-tjänstekontrakten enligt denna IG,
  i EURIDICE:s dokumentspår (IHE MHD). Bygger på EURIDICE (EU Health Data API) Document Access Provider.

  Gäller i dag provsvar (GetLaboratoryOrderOutcome): ett dokument per `laboratoryOrderOutcome`, som
  söks via DocumentReference (ITI-67) och hämtas som Bundle (ITI-68). Samma provsvar kan också
  hämtas som resurser enligt SEEHDSResourceAccessProvider.
"""
* name = "SEEHDSDocumentAccessProvider"
* status = #draft
* experimental = false
* date = "2026-12-09"
* publisher = "Inera AB"
* kind = #requirements
* instantiates = "http://hl7.eu/fhir/health-data-api/CapabilityStatement/EEHRxF-DocumentAccessProvider"
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml
* rest[+].mode = #server
* rest[=].documentation = "Alla sökningar är patientavgränsade (patient-parameter krävs), enligt EURIDICE. Varje utlämning loggas enligt SEEHDSAuditEventPatientQuery/SEEHDSAuditEventPatientRead."
* rest[=].resource[+].type = #DocumentReference
* rest[=].resource[=].supportedProfile[+] = Canonical(SEEHDSDocumentReferenceLab)
* rest[=].resource[=].documentation = "ITI-67 Find Document References. Ett provsvar söks med patient och type=http://loinc.org|11502-2 eller category=Laboratory-Reports."
* rest[=].resource[=].interaction[+].code = #read
* rest[=].resource[=].interaction[+].code = #search-type
* rest[=].resource[=].searchRevInclude[+] = "Provenance:target"
* rest[=].resource[=].searchParam[+].name = "patient"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[+].name = "type"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-type"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[+].name = "category"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/DocumentReference-category"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[+].name = "date"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/DocumentReference-date"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[+].name = "period"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/DocumentReference-period"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[+].name = "status"
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/DocumentReference-status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[+].type = #Bundle
* rest[=].resource[=].supportedProfile[+] = Canonical(SEEHDSBundleLab)
* rest[=].resource[=].documentation = "ITI-68 Retrieve Document. Dokumentet hämtas från DocumentReference.content.attachment.url."
* rest[=].resource[=].interaction[+].code = #read
* rest[=].resource[+].type = #Provenance
* rest[=].resource[=].supportedProfile[+] = Canonical(SEEHDSProvenance)
* rest[=].resource[=].interaction[+].code = #read
