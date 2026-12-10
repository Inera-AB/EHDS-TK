# SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Resursprofil: SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome) 

**Användningar:**

* Använd denna Profil: [SE EHDS Bundle – Provsvarsdokument (GetLaboratoryOrderOutcome)](StructureDefinition-SEEHDSBundleLab.md)
* Referera till denna Profil: [SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome)](StructureDefinition-SEEHDSDiagnosticReportLab.md)
* CapabilityStatements som använder denna Profil: [SE EHDS Resource Access Provider](CapabilityStatement-SEEHDSResourceAccessProvider.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.ehds.ehds-tk|current/StructureDefinition/StructureDefinition-SEEHDSCompositionLab.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [CompositionLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Composition-eu-lab.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [CompositionLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Composition-eu-lab.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [CompositionLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Composition-eu-lab.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [CompositionLabReportEu](http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Composition-eu-lab.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-SEEHDSCompositionLab.csv), [Excel](../StructureDefinition-SEEHDSCompositionLab.xlsx), [Schematron](../StructureDefinition-SEEHDSCompositionLab.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "SEEHDSCompositionLab",
  "url" : "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSCompositionLab",
  "version" : "0.13.0",
  "name" : "SEEHDSCompositionLab",
  "title" : "SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome)",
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
  "description" : "Composition för ett provsvar som dokument, ett per `laboratoryOrderOutcome` i\nGetLaboratoryOrderOutcome (v4.2, 4.1 och 3.1). Ärver HL7 Europe Laboratory Report\n(Composition-eu-lab) och är första posten i [SEEHDSBundleLab](StructureDefinition-SEEHDSBundleLab.html).\n\nSigneringen (`header.signature` i 4.2 och 4.1, `legalAuthenticator` i 3.1) anges i\n`attester[legalAuthenticator]`, som är dokumentets standardelement för juridisk signering.",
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
    "identity" : "fhirdocumentreference",
    "uri" : "http://hl7.org/fhir/documentreference",
    "name" : "FHIR DocumentReference"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Composition",
  "baseDefinition" : "http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Composition.meta.security",
      "path" : "Composition.meta.security",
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
      "id" : "Composition.meta.security:nopat",
      "path" : "Composition.meta.security",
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
      "id" : "Composition.identifier",
      "path" : "Composition.identifier",
      "short" : "Journaluppgiftens id (header.record.id; documentId i 3.1) – samma som DiagnosticReport.identifier[record]",
      "mustSupport" : true
    },
    {
      "id" : "Composition.status",
      "path" : "Composition.status",
      "short" : "final, preliminary eller amended – härleds från DiagnosticReport.status",
      "comment" : "DiagnosticReport.status final → final; registered, partial och preliminary → preliminary; amended och corrected → amended; cancelled och entered-in-error → entered-in-error.",
      "mustSupport" : true
    },
    {
      "id" : "Composition.type",
      "path" : "Composition.type",
      "short" : "Alltid LOINC 11502-2 Laboratory report (samma kodning som DiagnosticReport.code[reportType])",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11502-2"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Composition.subject",
      "path" : "Composition.subject",
      "short" : "Patient (header.accessControlHeader.patientId) – samma som DiagnosticReport.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPatient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.date",
      "path" : "Composition.date",
      "short" : "Journaluppgiftens tidpunkt (header.record.timestamp; documentTime i 3.1) – samma som DiagnosticReport.issued",
      "mustSupport" : true
    },
    {
      "id" : "Composition.author",
      "path" : "Composition.author",
      "short" : "Ansvarig person (header.author) som PractitionerRole; saknas den: vårdenheten (accessControlHeader.accountableCareUnit) som Organization",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole",
        "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.title",
      "path" : "Composition.title",
      "short" : "\"Provsvar\" följt av beställningstypens klartext (body.type.displayName)",
      "mustSupport" : true
    },
    {
      "id" : "Composition.attester:legalAuthenticator",
      "path" : "Composition.attester",
      "sliceName" : "legalAuthenticator",
      "short" : "Signering (header.signature; legalAuthenticator i 3.1)",
      "mustSupport" : true
    },
    {
      "id" : "Composition.attester:legalAuthenticator.time",
      "path" : "Composition.attester.time",
      "short" : "Signeringstidpunkt (header.signature.timestamp; legalAuthenticator.signatureTime i 3.1)",
      "mustSupport" : true
    },
    {
      "id" : "Composition.attester:legalAuthenticator.party",
      "path" : "Composition.attester.party",
      "short" : "Signatären (header.signature.id, .name, .byRole och .orgUnit) som PractitionerRole",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.custodian",
      "path" : "Composition.custodian",
      "short" : "Vårdgivaren (accessControlHeader.accountableCareGiver) – samma som Provenance.agent[custodian]",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.section",
      "path" : "Composition.section",
      "short" : "En sektion per groupOfAnalyses (4.2 och 4.1) eller en sektion för hela svaret (3.1)",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.title",
      "path" : "Composition.section.title",
      "short" : "groupOfAnalyses.name; annars beställningstypens klartext",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.code",
      "path" : "Composition.section.code",
      "short" : "groupOfAnalyses.code; annars studietyp enligt EU Lab (t.ex. LOINC 18719-5 Chemistry studies för klinisk kemi)",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.text",
      "path" : "Composition.section.text",
      "short" : "Genererat narrativ för analyserna i sektionen",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.entry",
      "path" : "Composition.section.entry",
      "short" : "Analyserna i gruppen (SEEHDSObservationLab)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab",
        "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDiagnosticReportLab"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:annotations",
      "path" : "Composition.section",
      "sliceName" : "annotations"
    },
    {
      "id" : "Composition.section:annotations.title",
      "path" : "Composition.section.title",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:annotations.code",
      "path" : "Composition.section.code",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:annotations.text",
      "path" : "Composition.section.text",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:annotations.entry",
      "path" : "Composition.section.entry",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab",
        "https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDiagnosticReportLab"]
      }],
      "mustSupport" : true
    }]
  }
}

```
