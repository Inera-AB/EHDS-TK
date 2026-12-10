# Exempel: metadata för provsvarsdokumentet (MHD) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Exempel DocumentReference: Exempel: metadata för provsvarsdokumentet (MHD)

Profil: [SE EHDS DocumentReference – Provsvarsdokument (MHD)](StructureDefinition-SEEHDSDocumentReferenceLab.md)

**masterIdentifier**: Identifier type for XDS UniqueId/urn:uuid:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f

**identifier**: `urn:oid:1.2.752.129.2.1.2.1`/LAB-2026-000123

**status**: Current

**type**: Laboratory report

**category**: medical test results, including laboratory and other diagnostic results and related reports

**subject**: [Tolvan Tolvansson (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)](Patient-SEEHDSPatientExample.md)

**date**: 2026-12-01 09:40:00+0100

**author**: Lars Labbläkare (Identifier: `urn:oid:1.2.752.29.4.19`/SE2321000016-5678)

**authenticator**: Identifier: `urn:oid:1.2.752.29.4.19`/SE2321000016-5678

**custodian**: Exempelregionen (Identifier: `urn:oid:1.2.752.29.4.19`/SE2321000016-15CQ)

> **content**

### Attachments

| | | | |
| :--- | :--- | :--- | :--- |
| - | **ContentType** | **Url** | **Creation** |
| * | application/fhir+json | [https://api.example.se/fhir/Bundle/SEEHDSBundleLabExample](https://api.example.se/fhir/Bundle/SEEHDSBundleLabExample) | 2026-12-01 09:40:00+0100 |


### Contexts

| | |
| :--- | :--- |
| - | **Period** |
| * | 2026-12-01 07:55:00+0100 --> 2026-12-01 07:55:00+0100 |



## Resource Content

```json
{
  "resourceType" : "DocumentReference",
  "id" : "SEEHDSDocumentReferenceLabExample",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDocumentReferenceLab"]
  },
  "masterIdentifier" : {
    "type" : {
      "coding" : [{
        "system" : "https://profiles.ihe.net/ITI/MHD/CodeSystem/IHE.MHD.MHDIdentifierType",
        "code" : "uniqueId"
      }]
    },
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f"
  },
  "identifier" : [{
    "system" : "urn:oid:1.2.752.129.2.1.2.1",
    "value" : "LAB-2026-000123"
  }],
  "status" : "current",
  "type" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "11502-2",
      "display" : "Laboratory report"
    }]
  },
  "category" : [{
    "coding" : [{
      "system" : "http://hl7.eu/fhir/health-data-api/CodeSystem/eehrxf-document-priority-category-cs",
      "code" : "Laboratory-Reports",
      "display" : "medical test results, including laboratory and other diagnostic results and related reports"
    }]
  }],
  "subject" : {
    "reference" : "Patient/SEEHDSPatientExample"
  },
  "date" : "2026-12-01T09:40:00+01:00",
  "author" : [{
    "identifier" : {
      "system" : "urn:oid:1.2.752.29.4.19",
      "value" : "SE2321000016-5678"
    },
    "display" : "Lars Labbläkare"
  }],
  "authenticator" : {
    "identifier" : {
      "system" : "urn:oid:1.2.752.29.4.19",
      "value" : "SE2321000016-5678"
    }
  },
  "custodian" : {
    "identifier" : {
      "system" : "urn:oid:1.2.752.29.4.19",
      "value" : "SE2321000016-15CQ"
    },
    "display" : "Exempelregionen"
  },
  "content" : [{
    "attachment" : {
      "contentType" : "application/fhir+json",
      "url" : "https://api.example.se/fhir/Bundle/SEEHDSBundleLabExample",
      "creation" : "2026-12-01T09:40:00+01:00"
    }
  }],
  "context" : {
    "period" : {
      "start" : "2026-12-01T07:55:00+01:00",
      "end" : "2026-12-01T07:55:00+01:00"
    }
  }
}

```
