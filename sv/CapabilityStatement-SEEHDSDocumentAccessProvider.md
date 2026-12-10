# SE EHDS Document Access Provider - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## CapabilityStatement: SE EHDS Document Access Provider 

 [Rå OpenAPI-Swagger-definitionsfil](../SEEHDSDocumentAccessProvider.openapi.json) | [Ladda ner](../SEEHDSDocumentAccessProvider.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "SEEHDSDocumentAccessProvider",
  "url" : "https://fhir.inera.se/ig/ehds-tk/CapabilityStatement/SEEHDSDocumentAccessProvider",
  "version" : "0.13.0",
  "name" : "SEEHDSDocumentAccessProvider",
  "title" : "SE EHDS Document Access Provider",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-09",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Krav på ett FHIR-API som tillhandahåller dokument från RIVTA-tjänstekontrakten enligt denna IG,\ni EURIDICE:s dokumentspår (IHE MHD). Bygger på EURIDICE (EU Health Data API) Document Access Provider.\n\nGäller i dag provsvar (GetLaboratoryOrderOutcome): ett dokument per `laboratoryOrderOutcome`, som\nsöks via DocumentReference (ITI-67) och hämtas som Bundle (ITI-68). Samma provsvar kan också\nhämtas som resurser enligt SEEHDSResourceAccessProvider.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "kind" : "requirements",
  "instantiates" : ["http://hl7.eu/fhir/health-data-api/CapabilityStatement/EEHRxF-DocumentAccessProvider"],
  "fhirVersion" : "4.0.1",
  "format" : ["json", "xml"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "Alla sökningar är patientavgränsade (patient-parameter krävs), enligt EURIDICE. Varje utlämning loggas enligt SEEHDSAuditEventPatientQuery/SEEHDSAuditEventPatientRead.",
    "resource" : [{
      "type" : "DocumentReference",
      "supportedProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDocumentReferenceLab"],
      "documentation" : "ITI-67 Find Document References. Ett provsvar söks med patient och type=http://loinc.org|11502-2 eller category=Laboratory-Reports.",
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }],
      "searchRevInclude" : ["Provenance:target"],
      "searchParam" : [{
        "name" : "patient",
        "definition" : "http://hl7.org/fhir/SearchParameter/clinical-patient",
        "type" : "reference"
      },
      {
        "name" : "type",
        "definition" : "http://hl7.org/fhir/SearchParameter/clinical-type",
        "type" : "token"
      },
      {
        "name" : "category",
        "definition" : "http://hl7.org/fhir/SearchParameter/DocumentReference-category",
        "type" : "token"
      },
      {
        "name" : "date",
        "definition" : "http://hl7.org/fhir/SearchParameter/DocumentReference-date",
        "type" : "date"
      },
      {
        "name" : "period",
        "definition" : "http://hl7.org/fhir/SearchParameter/DocumentReference-period",
        "type" : "date"
      },
      {
        "name" : "status",
        "definition" : "http://hl7.org/fhir/SearchParameter/DocumentReference-status",
        "type" : "token"
      }]
    },
    {
      "type" : "Bundle",
      "supportedProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSBundleLab"],
      "documentation" : "ITI-68 Retrieve Document. Dokumentet hämtas från DocumentReference.content.attachment.url.",
      "interaction" : [{
        "code" : "read"
      }]
    },
    {
      "type" : "Provenance",
      "supportedProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSProvenance"],
      "interaction" : [{
        "code" : "read"
      }]
    }]
  }]
}

```
