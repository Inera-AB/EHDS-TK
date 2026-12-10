# SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Resursprofil: SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome) 

**Användningar:**

* Använd denna Profil: [SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome)](StructureDefinition-SEEHDSBundleLab.md)
* Referera till denna Profil: [SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome)](StructureDefinition-SEEHDSCompositionLab.md)
* CapabilityStatements som använder denna Profil: [SE EHDS Resource Access Provider](CapabilityStatement-SEEHDSResourceAccessProvider.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.ehds.ehds-tk|current/StructureDefinition/StructureDefinition-SEEHDSDiagnosticReportLab.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [DiagnosticReportLabEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-DiagnosticReport-eu-lab.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [DiagnosticReportLabEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-DiagnosticReport-eu-lab.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [DiagnosticReportLabEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-DiagnosticReport-eu-lab.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [DiagnosticReportLabEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-DiagnosticReport-eu-lab.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-SEEHDSDiagnosticReportLab.csv), [Excel](../StructureDefinition-SEEHDSDiagnosticReportLab.xlsx), [Schematron](../StructureDefinition-SEEHDSDiagnosticReportLab.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "SEEHDSDiagnosticReportLab",
  "url" : "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDiagnosticReportLab",
  "version" : "0.13.0",
  "name" : "SEEHDSDiagnosticReportLab",
  "title" : "SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome)",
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
  "description" : "Profil för laboratorieresultat mappat från RIVTA-tjänstekontraktet GetLaboratoryOrderOutcome\n(clinicalprocess:healthcond:actoutcome v4.2, 4.1 och 3.1).\n\nÄrver HL7 Europe Laboratory Report (DiagnosticReport-eu-lab), som är innehålls-IG för provsvar\ni EURIDICE. Ett provsvar är ett dokument ([SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html))\noch DiagnosticReport pekar alltid på dokumentets Composition. Samma DiagnosticReport kan också\nhämtas som resurs, se [Dokumentspåret](mapping-getlaboratoryorderoutcome.html#dokumentsparet).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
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
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "DiagnosticReport",
  "baseDefinition" : "http://hl7.eu/fhir/laboratory/StructureDefinition/DiagnosticReport-eu-lab",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "DiagnosticReport.meta.source",
      "path" : "DiagnosticReport.meta.source",
      "short" : "Källsystem HSA-id (header.sourceSystemId) – https://tjanstekatalogen.inera.se/Endpoint/{hsaId} (GENERAL-005)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.meta.security",
      "path" : "DiagnosticReport.meta.security",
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
      "id" : "DiagnosticReport.meta.security:nopat",
      "path" : "DiagnosticReport.meta.security",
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
      "id" : "DiagnosticReport.extension:DiagnosticReportCompositionR5",
      "path" : "DiagnosticReport.extension",
      "sliceName" : "DiagnosticReportCompositionR5",
      "short" : "Provsvarsdokumentets Composition (SEEHDSCompositionLab)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.extension:DiagnosticReportCompositionR5.value[x]",
      "path" : "DiagnosticReport.extension.value[x]",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSCompositionLab"]
      }]
    },
    {
      "id" : "DiagnosticReport.identifier",
      "path" : "DiagnosticReport.identifier",
      "short" : "Journaluppgiftens id (header.record.id) samt beställnings-id och laboratoriets id. header.record.id ska vara samma som Composition.identifier (EU Lab dr-comp-identifier)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.status",
      "path" : "DiagnosticReport.status",
      "short" : "Svarstatus – härledd (inget statusfält i TKBn)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.category",
      "path" : "DiagnosticReport.category",
      "short" : "Laboratoriekategori",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.code",
      "path" : "DiagnosticReport.code",
      "short" : "LOINC 11502-2 Laboratory report och beställningstypen (laboratoryOrderOutcome.body.type)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.code.coding",
      "path" : "DiagnosticReport.code.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "$this"
        }],
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "DiagnosticReport.code.coding:reportType",
      "path" : "DiagnosticReport.code.coding",
      "sliceName" : "reportType",
      "short" : "Alltid LOINC 11502-2, samma kodning som Composition.type (EU Lab dr-comp-type)",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://loinc.org",
        "code" : "11502-2"
      },
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.subject",
      "path" : "DiagnosticReport.subject",
      "short" : "Patient (header.accessControlHeader.patientId – JoL-header)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPatient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.effective[x]:effectiveDateTime",
      "path" : "DiagnosticReport.effective[x]",
      "sliceName" : "effectiveDateTime",
      "short" : "Kliniskt relevant tidpunkt (härledd; specimen.timestamp → Specimen.collection.collectedDateTime)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }],
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.issued",
      "path" : "DiagnosticReport.issued",
      "short" : "Svarstidpunkt (header.record.timestamp)",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.performer",
      "path" : "DiagnosticReport.performer",
      "short" : "Ansvarig laboratorium/personal (header.author.orgUnit)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole",
        "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.performer:organization",
      "path" : "DiagnosticReport.performer",
      "sliceName" : "organization",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }]
    },
    {
      "id" : "DiagnosticReport.specimen",
      "path" : "DiagnosticReport.specimen",
      "short" : "Provmaterial (groupOfAnalyses.analysis.specimen) – Specimen-eu-lab",
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.result",
      "path" : "DiagnosticReport.result",
      "short" : "Enskilda analysresultat (groupOfAnalyses.analysis)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "DiagnosticReport.conclusion",
      "path" : "DiagnosticReport.conclusion",
      "short" : "Beställningsinformation/fritext (laboratoryOrderOutcome.body.text)",
      "mustSupport" : true
    }]
  }
}

```
