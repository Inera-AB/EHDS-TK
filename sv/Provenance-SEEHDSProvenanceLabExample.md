# Exempel: Provenance för provsvarsdokumentet - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Exempel Provenance: Exempel: Provenance för provsvarsdokumentet

Profil: [SE EHDS Provenance](StructureDefinition-SEEHDSProvenance.md)

Härkomst för [DocumentReference: masterIdentifier = UUID:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f; identifier = urn:oid:1.2.752.129.2.1.2.1#LAB-2026-000123; status = current; type = Laboratory report; category = medical test results, including laboratory and other diagnostic results and related reports; date = 2026-12-01 09:40:00+0100](DocumentReference-SEEHDSDocumentReferenceLabExample.md)

Sammanfattning

| | |
| :--- | :--- |
| Registrerad | 2026-12-01 09:40:00+0100 |

**Agenter**

* **Typ**: Custodian
  * **vem**: Exempelregionen (Identifier:`urn:oid:1.2.752.29.4.19`/SE2321000016-15CQ)
  * **På uppdrag av**: 
* **Typ**: Author
  * **vem**: Lars Labbläkare (Identifier:`urn:oid:1.2.752.29.4.19`/SE2321000016-5678)
  * **På uppdrag av**: Klinisk kemi, Exempelsjukhuset (Identifier:`urn:oid:1.2.752.29.4.19`/SE2321000016-LAB1)



## Resource Content

```json
{
  "resourceType" : "Provenance",
  "id" : "SEEHDSProvenanceLabExample",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSProvenance"]
  },
  "target" : [{
    "reference" : "DocumentReference/SEEHDSDocumentReferenceLabExample"
  }],
  "recorded" : "2026-12-01T09:40:00+01:00",
  "agent" : [{
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
        "code" : "custodian",
        "display" : "Custodian"
      }]
    },
    "who" : {
      "identifier" : {
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-15CQ"
      },
      "display" : "Exempelregionen"
    }
  },
  {
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
        "code" : "author",
        "display" : "Author"
      }]
    },
    "who" : {
      "identifier" : {
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-5678"
      },
      "display" : "Lars Labbläkare"
    },
    "onBehalfOf" : {
      "identifier" : {
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-LAB1"
      },
      "display" : "Klinisk kemi, Exempelsjukhuset"
    }
  }]
}

```
