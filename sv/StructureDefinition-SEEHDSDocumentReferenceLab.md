# SE EHDS DocumentReference – Provsvarsdokument (MHD) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Resursprofil: SE EHDS DocumentReference – Provsvarsdokument (MHD) 

**Användningar:**

* Exempel för denna Profil: [DocumentReference/SEEHDSDocumentReferenceLabExample](DocumentReference-SEEHDSDocumentReferenceLabExample.md)
* CapabilityStatements som använder denna Profil: [SE EHDS Document Access Provider](CapabilityStatement-SEEHDSDocumentAccessProvider.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.ehds.ehds-tk|current/StructureDefinition/StructureDefinition-SEEHDSDocumentReferenceLab.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [EehrxfMhdDocumentReference](http://hl7.eu/fhir/health-data-api/1.0.0-ballot/StructureDefinition-EehrxfMhdDocumentReference.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [EehrxfMhdDocumentReference](http://hl7.eu/fhir/health-data-api/1.0.0-ballot/StructureDefinition-EehrxfMhdDocumentReference.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [EehrxfMhdDocumentReference](http://hl7.eu/fhir/health-data-api/1.0.0-ballot/StructureDefinition-EehrxfMhdDocumentReference.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [EehrxfMhdDocumentReference](http://hl7.eu/fhir/health-data-api/1.0.0-ballot/StructureDefinition-EehrxfMhdDocumentReference.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-SEEHDSDocumentReferenceLab.csv), [Excel](../StructureDefinition-SEEHDSDocumentReferenceLab.xlsx), [Schematron](../StructureDefinition-SEEHDSDocumentReferenceLab.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "SEEHDSDocumentReferenceLab",
  "url" : "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDocumentReferenceLab",
  "version" : "0.13.0",
  "name" : "SEEHDSDocumentReferenceLab",
  "title" : "SE EHDS DocumentReference – Provsvarsdokument (MHD)",
  "status" : "draft",
  "date" : "2026-12-10T10:47:20+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Metadata för ett provsvarsdokument ([SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html))\ni EURIDICE:s dokumentspår. Ärver EURIDICE:s EehrxfMhdDocumentReference (IHE MHD Minimal).\nSöks med MHD ITI-67 och pekar på dokumentet, som hämtas med ITI-68.\n\nLagkrav och säkerhet (PDL) hålls i metadataskiktet: vårdgivaren i `custodian`,\n`approvedForPatient` i `meta.security`, och informationsägande vårdenhet i Provenance.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "DocumentEntry-Mapping",
    "uri" : "urn:ihe:iti:xds:documententry",
    "name" : "XDS and MHD Mapping"
  },
  {
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "fhircomposition",
    "uri" : "http://hl7.org/fhir/composition",
    "name" : "FHIR Composition"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "xds",
    "uri" : "http://ihe.net/xds",
    "name" : "XDS metadata equivalent"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "DocumentReference",
  "baseDefinition" : "http://hl7.eu/fhir/health-data-api/StructureDefinition/EehrxfMhdDocumentReference",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "DocumentReference",
      "path" : "DocumentReference"
    },
    {
      "id" : "DocumentReference.meta.security",
      "path" : "DocumentReference.meta.security",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "code"
        }],
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.meta.security:nopat",
      "path" : "DocumentReference.meta.security",
      "sliceName" : "nopat",
      "short" : "Ej för patient (approvedForPatient = false i TK-headern) – se PDL-001",
      "definition" : "Anges när approvedForPatient i tjänstekontraktets header är false. Utelämnas när värdet är true. Koden är NOPAT från v3-ActCode (inte NOPATIENT, som inte finns i kodverket).",
      "min" : 0,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "NOPAT"
      },
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.masterIdentifier",
      "path" : "DocumentReference.masterIdentifier",
      "short" : "Dokumentets id – samma som Bundle.identifier",
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.identifier",
      "path" : "DocumentReference.identifier",
      "short" : "Journaluppgiftens id (header.record.id) – samma som Composition.identifier"
    },
    {
      "id" : "DocumentReference.status",
      "path" : "DocumentReference.status",
      "patternCode" : "current",
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.type",
      "path" : "DocumentReference.type",
      "short" : "Alltid LOINC 11502-2 Laboratory report (EURIDICE eehrxf-document-type-laboratory-report-vs)",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11502-2"
        }]
      }
    },
    {
      "id" : "DocumentReference.category",
      "path" : "DocumentReference.category",
      "short" : "EHDS prioriterad kategori: Laboratory-Reports (som i EURIDICE:s exempel)",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://hl7.eu/fhir/health-data-api/CodeSystem/eehrxf-document-priority-category-cs",
          "code" : "Laboratory-Reports"
        }]
      }
    },
    {
      "id" : "DocumentReference.subject",
      "path" : "DocumentReference.subject",
      "short" : "Patient (header.accessControlHeader.patientId)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPatient"]
      }]
    },
    {
      "id" : "DocumentReference.date",
      "path" : "DocumentReference.date",
      "short" : "Journaluppgiftens tidpunkt (header.record.timestamp) – samma som Composition.date"
    },
    {
      "id" : "DocumentReference.author",
      "path" : "DocumentReference.author",
      "short" : "Samma som Composition.author",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole",
        "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }]
    },
    {
      "id" : "DocumentReference.authenticator",
      "path" : "DocumentReference.authenticator",
      "short" : "Signatären – samma som Composition.attester[legalAuthenticator].party",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.custodian",
      "path" : "DocumentReference.custodian",
      "short" : "Vårdgivaren (accessControlHeader.accountableCareGiver)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.content",
      "path" : "DocumentReference.content",
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.content.attachment.contentType",
      "path" : "DocumentReference.content.attachment.contentType",
      "short" : "application/fhir+json eller application/fhir+xml",
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.content.attachment.url",
      "path" : "DocumentReference.content.attachment.url",
      "short" : "Url till dokumentet (Bundle) för ITI-68",
      "mustSupport" : true
    },
    {
      "id" : "DocumentReference.content.format",
      "path" : "DocumentReference.content.format",
      "short" : "Innehållsformat: urn:ietf:rfc:3986#http://hl7.eu/fhir/laboratory/StructureDefinition/Bundle-eu-lab, som i EURIDICE:s exempel",
      "comment" : "Inte fast i profilen: FHIR-validatorn underkänner i dag koden mot IHE:s formatcode-värdemängd, också i EURIDICE:s eget exempel. Se version-history.md (0.13.0)."
    },
    {
      "id" : "DocumentReference.context.period",
      "path" : "DocumentReference.context.period",
      "short" : "Provtagningstid (tidigaste och senaste specimen.timestamp) – samma som DiagnosticReport.effective[x]"
    },
    {
      "id" : "DocumentReference.context.related",
      "path" : "DocumentReference.context.related",
      "short" : "DiagnosticReport för svaret, så att dokumentet och resursen kan kopplas ihop",
      "mustSupport" : true
    }]
  }
}

```
