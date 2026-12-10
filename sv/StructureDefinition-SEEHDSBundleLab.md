# SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Resursprofil: SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome) 

**Användningar:**

* Exempel för denna Profil: [Bundle/SEEHDSBundleLabExample](Bundle-SEEHDSBundleLabExample.md)
* CapabilityStatements som använder denna Profil: [SE EHDS Document Access Provider](CapabilityStatement-SEEHDSDocumentAccessProvider.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.ehds.ehds-tk|current/StructureDefinition/StructureDefinition-SEEHDSBundleLab.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [BundleLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Bundle-eu-lab.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [BundleLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Bundle-eu-lab.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [BundleLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Bundle-eu-lab.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [BundleLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Bundle-eu-lab.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-SEEHDSBundleLab.csv), [Excel](../StructureDefinition-SEEHDSBundleLab.xlsx), [Schematron](../StructureDefinition-SEEHDSBundleLab.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "SEEHDSBundleLab",
  "url" : "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSBundleLab",
  "version" : "0.13.0",
  "name" : "SEEHDSBundleLab",
  "title" : "SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome)",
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
  "description" : "Ett provsvar som FHIR-dokument (Bundle av typen document), ett per `laboratoryOrderOutcome` i\nGetLaboratoryOrderOutcome (v4.2, 4.1 och 3.1). Ärver HL7 Europe Laboratory Report (Bundle-eu-lab),\nsom EURIDICE anger som innehålls-IG för provsvar i dokumentspåret (MHD).\n\nDokumentet hämtas med MHD ITI-68 via [SEEHDSDocumentReferenceLab](StructureDefinition-SEEHDSDocumentReferenceLab.html),\nse [SEEHDSDocumentAccessProvider](CapabilityStatement-SEEHDSDocumentAccessProvider.html).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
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
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Bundle",
  "baseDefinition" : "http://hl7.eu/fhir/laboratory/StructureDefinition/Bundle-eu-lab",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Bundle",
      "path" : "Bundle"
    },
    {
      "id" : "Bundle.identifier",
      "path" : "Bundle.identifier",
      "short" : "Dokumentinstansens id – samma som DocumentReference.masterIdentifier",
      "comment" : "Rekommendation: urn:uuid som härleds från header.sourceSystemId, header.record.id och header.record.timestamp, så att samma version av svaret alltid får samma id och en ny version ett nytt id.",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.timestamp",
      "path" : "Bundle.timestamp",
      "short" : "När dokumentet sattes samman av API:et",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry:composition",
      "path" : "Bundle.entry",
      "sliceName" : "composition"
    },
    {
      "id" : "Bundle.entry:composition.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Composition",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSCompositionLab"]
      }]
    },
    {
      "id" : "Bundle.entry:diagnosticReport",
      "path" : "Bundle.entry",
      "sliceName" : "diagnosticReport"
    },
    {
      "id" : "Bundle.entry:diagnosticReport.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "DiagnosticReport",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDiagnosticReportLab"]
      }]
    },
    {
      "id" : "Bundle.entry:patient",
      "path" : "Bundle.entry",
      "sliceName" : "patient"
    },
    {
      "id" : "Bundle.entry:patient.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Patient",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPatient"]
      }]
    },
    {
      "id" : "Bundle.entry:observation",
      "path" : "Bundle.entry",
      "sliceName" : "observation"
    },
    {
      "id" : "Bundle.entry:observation.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Observation",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab"]
      }]
    },
    {
      "id" : "Bundle.entry:organization",
      "path" : "Bundle.entry",
      "sliceName" : "organization"
    },
    {
      "id" : "Bundle.entry:organization.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Organization",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }]
    },
    {
      "id" : "Bundle.entry:practitionerRole",
      "path" : "Bundle.entry",
      "sliceName" : "practitionerRole"
    },
    {
      "id" : "Bundle.entry:practitionerRole.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "PractitionerRole",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole"]
      }]
    },
    {
      "id" : "Bundle.entry:provenance",
      "path" : "Bundle.entry",
      "sliceName" : "provenance",
      "short" : "Normalt tom: Provenance ligger i metadataskiktet och hämtas med DocumentReference (_revinclude=Provenance:target)"
    },
    {
      "id" : "Bundle.entry:provenance.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Provenance",
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSProvenance"]
      }]
    }]
  }
}

```
