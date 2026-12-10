# Exempel: provsvar som dokument (GetLaboratoryOrderOutcome 4.2) - Inera EHDS Tjänstekontrakt – FHIR Implementation Guide v0.13.0

## Exempel Bundle: Exempel: provsvar som dokument (GetLaboratoryOrderOutcome 4.2)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "SEEHDSBundleLabExample",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSBundleLab"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f"
  },
  "type" : "document",
  "timestamp" : "2026-12-01T10:05:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e02",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "SEEHDSCompositionLabExample",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSCompositionLab"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_SEEHDSCompositionLabExample\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Composition SEEHDSCompositionLabExample</b></p><a name=\"SEEHDSCompositionLabExample\"> </a><a name=\"hcSEEHDSCompositionLabExample\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSCompositionLab.html\">SE EHDS Composition – Provsvarsdokument (GetLaboratoryOrderOutcome)</a></p></div><p><b>identifier</b>: <code>urn:oid:1.2.752.129.2.1.2.1</code>/LAB-2026-000123</p><p><b>status</b>: Final</p><p><b>type</b>: <span title=\"Koder:{http://loinc.org 11502-2}\">Laboratory report</span></p><p><b>date</b>: 2026-12-01 09:40:00+0100</p><p><b>author</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09\">Lars Labbläkare at Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1) (urn:oid:1.2.752.29.4.19#SE2321000016-5678)</a></p><p><b>title</b>: Provsvar klinisk kemi</p><h3>Attesters</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Mode</b></td><td><b>Time</b></td><td><b>Party</b></td></tr><tr><td style=\"display: none\">*</td><td>Legal</td><td>2026-12-01 09:45:00+0100</td><td><a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09\">Lars Labbläkare at Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1) (urn:oid:1.2.752.29.4.19#SE2321000016-5678)</a></td></tr></table><p><b>custodian</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08\">Exempelregionen (urn:oid:1.2.752.29.4.19#SE2321000016-15CQ)</a></p></div>"
      },
      "identifier" : {
        "system" : "urn:oid:1.2.752.129.2.1.2.1",
        "value" : "LAB-2026-000123"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11502-2",
          "display" : "Laboratory report"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
      },
      "date" : "2026-12-01T09:40:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09"
      }],
      "title" : "Provsvar klinisk kemi",
      "attester" : [{
        "mode" : "legal",
        "time" : "2026-12-01T09:45:00+01:00",
        "party" : {
          "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09"
        }
      }],
      "custodian" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08"
      },
      "section" : [{
        "title" : "Blodstatus och njurfunktion",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "18719-5",
            "display" : "Chemistry studies (set)"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B-Hemoglobin</td><td>141 g/L</td></tr><tr><td>P-Kreatinin</td><td>118 µmol/L (H)</td></tr></table></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04"
        },
        {
          "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05"
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e03",
    "resource" : {
      "resourceType" : "DiagnosticReport",
      "id" : "SEEHDSDiagnosticReportLabExample",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSDiagnosticReportLab"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"DiagnosticReport_SEEHDSDiagnosticReportLabExample\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: DiagnosticReport SEEHDSDiagnosticReportLabExample</b></p><a name=\"SEEHDSDiagnosticReportLabExample\"> </a><a name=\"hcSEEHDSDiagnosticReportLabExample\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSDiagnosticReportLab.html\">SE EHDS DiagnosticReport – Provsvar (GetLaboratoryOrderOutcome)</a></p></div><h2><span title=\"Koder:{http://loinc.org 11502-2}\">Klinisk kemi</span> (<span title=\"Koder:{http://terminology.hl7.org/CodeSystem/v2-0074 CH}\">Chemistry</span>) </h2><table class=\"grid\"><tr><td>Subjekt</td><td>Tolvan Tolvansson  (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)</td></tr><tr><td>När för</td><td>2026-12-01 07:55:00+0100</td></tr><tr><td>Rapporterad</td><td>2026-12-01 09:40:00+0100</td></tr><tr><td>Utförare</td><td> <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07\">Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1)</a></td></tr><tr><td>Identifierare</td><td> <code>urn:oid:1.2.752.129.2.1.2.1</code>/LAB-2026-000123</td></tr></table><p><b>Rapportdetaljer</b></p><table class=\"grid\"><tr><td><b>Kod</b></td><td><b>Värde</b></td><td><b>Referensintervall</b></td><td><b>Flaggor</b></td></tr><tr><td><a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04\"><span title=\"Koder:{http://npu-terminology.org NPU28309}\">B-Hemoglobin</span></a></td><td>141 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span></td><td>117 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span> - 153 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span></td><td>Final</td></tr><tr><td><a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05\"><span title=\"Koder:{http://npu-terminology.org NPU04998}\">P-Kreatinin</span></a></td><td>118 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span></td><td>45 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span> - 90 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span></td><td>Final, <span title=\"Koder:{http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation H}\">High</span></td></tr></table></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition",
        "valueReference" : {
          "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e02"
        }
      }],
      "identifier" : [{
        "system" : "urn:oid:1.2.752.129.2.1.2.1",
        "value" : "LAB-2026-000123"
      }],
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0074",
          "code" : "CH",
          "display" : "Chemistry"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11502-2",
          "display" : "Laboratory report"
        }],
        "text" : "Klinisk kemi"
      },
      "subject" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
      },
      "effectiveDateTime" : "2026-12-01T07:55:00+01:00",
      "issued" : "2026-12-01T09:40:00.000+01:00",
      "performer" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
      }],
      "specimen" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"
      }],
      "result" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04"
      },
      {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SEEHDSObservationLabHbExample",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SEEHDSObservationLabHbExample\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Observation SEEHDSObservationLabHbExample</b></p><a name=\"SEEHDSObservationLabHbExample\"> </a><a name=\"hcSEEHDSObservationLabHbExample\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSObservationLab.html\">SE EHDS Observation – Laboratoriesvar (GetLaboratoryOrderOutcome)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Koder:{http://terminology.hl7.org/CodeSystem/observation-category laboratory}\">Laboratory</span></p><p><b>code</b>: <span title=\"Koder:{http://npu-terminology.org NPU28309}\">B-Hemoglobin</span></p><p><b>subject</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01\">Tolvan Tolvansson  (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)</a></p><p><b>effective</b>: 2026-12-01 07:55:00+0100</p><p><b>performer</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07\">Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1)</a></p><p><b>value</b>: 141 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span></p><p><b>specimen</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06\">Specimen: identifier = urn:oid:1.2.752.129.2.1.2.1#PROV-778899; type = Venblod</a></p><h3>ReferenceRanges</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Low</b></td><td><b>High</b></td></tr><tr><td style=\"display: none\">*</td><td>117 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span></td><td>153 g/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodg/L = 'g/L')</span></td></tr></table></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "laboratory"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://npu-terminology.org",
          "code" : "NPU28309",
          "display" : "B—Haemoglobin; mass c. = ? g/L"
        }],
        "text" : "B-Hemoglobin"
      },
      "subject" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
      },
      "effectiveDateTime" : "2026-12-01T07:55:00+01:00",
      "performer" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
      }],
      "valueQuantity" : {
        "value" : 141,
        "unit" : "g/L",
        "system" : "http://unitsofmeasure.org",
        "code" : "g/L"
      },
      "specimen" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"
      },
      "referenceRange" : [{
        "low" : {
          "value" : 117,
          "unit" : "g/L",
          "system" : "http://unitsofmeasure.org",
          "code" : "g/L"
        },
        "high" : {
          "value" : 153,
          "unit" : "g/L",
          "system" : "http://unitsofmeasure.org",
          "code" : "g/L"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SEEHDSObservationLabKreaExample",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSObservationLab"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SEEHDSObservationLabKreaExample\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Observation SEEHDSObservationLabKreaExample</b></p><a name=\"SEEHDSObservationLabKreaExample\"> </a><a name=\"hcSEEHDSObservationLabKreaExample\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSObservationLab.html\">SE EHDS Observation – Laboratoriesvar (GetLaboratoryOrderOutcome)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Koder:{http://terminology.hl7.org/CodeSystem/observation-category laboratory}\">Laboratory</span></p><p><b>code</b>: <span title=\"Koder:{http://npu-terminology.org NPU04998}\">P-Kreatinin</span></p><p><b>subject</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01\">Tolvan Tolvansson  (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)</a></p><p><b>effective</b>: 2026-12-01 07:55:00+0100</p><p><b>performer</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07\">Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1)</a></p><p><b>value</b>: 118 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span></p><p><b>interpretation</b>: <span title=\"Koder:{http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation H}\">High</span></p><p><b>specimen</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06\">Specimen: identifier = urn:oid:1.2.752.129.2.1.2.1#PROV-778899; type = Venblod</a></p><h3>ReferenceRanges</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Low</b></td><td><b>High</b></td></tr><tr><td style=\"display: none\">*</td><td>45 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span></td><td>90 µmol/L<span style=\"background: LightGoldenRodYellow\"> (Detaljer: UCUM  kodumol/L = 'umol/L')</span></td></tr></table></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "laboratory"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://npu-terminology.org",
          "code" : "NPU04998",
          "display" : "P—Creatininium; subst.c.(enz.) = ? µmol/L"
        }],
        "text" : "P-Kreatinin"
      },
      "subject" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
      },
      "effectiveDateTime" : "2026-12-01T07:55:00+01:00",
      "performer" : [{
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
      }],
      "valueQuantity" : {
        "value" : 118,
        "unit" : "µmol/L",
        "system" : "http://unitsofmeasure.org",
        "code" : "umol/L"
      },
      "interpretation" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation",
          "code" : "H",
          "display" : "High"
        }]
      }],
      "specimen" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"
      },
      "referenceRange" : [{
        "low" : {
          "value" : 45,
          "unit" : "µmol/L",
          "system" : "http://unitsofmeasure.org",
          "code" : "umol/L"
        },
        "high" : {
          "value" : 90,
          "unit" : "µmol/L",
          "system" : "http://unitsofmeasure.org",
          "code" : "umol/L"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "SEEHDSLabPatientInline",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPatient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_SEEHDSLabPatientInline\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Patient SEEHDSLabPatientInline</b></p><a name=\"SEEHDSLabPatientInline\"> </a><a name=\"hcSEEHDSLabPatientInline\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSPatient.html\">SE EHDS Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Tolvan Tolvansson  (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)</p><hr/></div>"
      },
      "identifier" : [{
        "system" : "http://electronichealth.se/identifier/personnummer",
        "value" : "191212121212"
      }],
      "name" : [{
        "family" : "Tolvansson",
        "given" : ["Tolvan"]
      }],
      "birthDate" : "1912-12-12"
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06",
    "resource" : {
      "resourceType" : "Specimen",
      "id" : "SEEHDSLabSpecimenInline",
      "meta" : {
        "profile" : ["http://hl7.eu/fhir/laboratory/StructureDefinition/Specimen-eu-lab"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Specimen_SEEHDSLabSpecimenInline\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Specimen SEEHDSLabSpecimenInline</b></p><a name=\"SEEHDSLabSpecimenInline\"> </a><a name=\"hcSEEHDSLabSpecimenInline\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"http://hl7.eu/fhir/laboratory/2.1.0/StructureDefinition-Specimen-eu-lab.html\">Specimen: Laboratory</a></p></div><p><b>identifier</b>: <code>urn:oid:1.2.752.129.2.1.2.1</code>/PROV-778899</p><p><b>type</b>: <span title=\"Koder:{http://snomed.info/sct 119297000}\">Venblod</span></p><p><b>subject</b>: <a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01\">Tolvan Tolvansson  (inget angivet kön), Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)</a></p><h3>Collections</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Collected[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>2026-12-01 07:55:00+0100</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "urn:oid:1.2.752.129.2.1.2.1",
        "value" : "PROV-778899"
      }],
      "type" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "119297000",
          "display" : "Blood specimen"
        }],
        "text" : "Venblod"
      },
      "subject" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
      },
      "collection" : {
        "collectedDateTime" : "2026-12-01T07:55:00+01:00"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "SEEHDSLabOrgUnitInline",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_SEEHDSLabOrgUnitInline\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Organization SEEHDSLabOrgUnitInline</b></p><a name=\"SEEHDSLabOrgUnitInline\"> </a><a name=\"hcSEEHDSLabOrgUnitInline\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSOrganization.html\">SE EHDS Organization – Organisationsenhet</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1)</p><hr/></div>"
      },
      "identifier" : [{
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-LAB1"
      }],
      "name" : "Klinisk kemi, Exempelsjukhuset"
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "SEEHDSLabCareProviderInline",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSOrganization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_SEEHDSLabCareProviderInline\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: Organization SEEHDSLabCareProviderInline</b></p><a name=\"SEEHDSLabCareProviderInline\"> </a><a name=\"hcSEEHDSLabCareProviderInline\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSOrganization.html\">SE EHDS Organization – Organisationsenhet</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Exempelregionen (urn:oid:1.2.752.29.4.19#SE2321000016-15CQ)</p><hr/></div>"
      },
      "identifier" : [{
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-15CQ"
      }],
      "name" : "Exempelregionen"
    }
  },
  {
    "fullUrl" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09",
    "resource" : {
      "resourceType" : "PractitionerRole",
      "id" : "SEEHDSLabSignerInline",
      "meta" : {
        "profile" : ["https://fhir.inera.se/ig/ehds-tk/StructureDefinition/SEEHDSPractitionerRole"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"PractitionerRole_SEEHDSLabSignerInline\"> </a><p class=\"res-header-id\"><b>Genererad berättande text: PractitionerRole SEEHDSLabSignerInline</b></p><a name=\"SEEHDSLabSignerInline\"> </a><a name=\"hcSEEHDSLabSignerInline\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-SEEHDSPractitionerRole.html\">SE EHDS PractitionerRole – Hälso- och sjukvårdspersonal i uppdrag</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Lars Labbläkare at Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1) (urn:oid:1.2.752.29.4.19#SE2321000016-5678)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"The practitioner who is able to provide the services in this role\">Practitioner:</td><td colspan=\"3\">Lars Labbläkare</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The organization where the practitioner performs the roles\">Organization:</td><td colspan=\"3\"><a href=\"Bundle-SEEHDSBundleLabExample.html#urn-uuid-5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07\">Klinisk kemi, Exempelsjukhuset (urn:oid:1.2.752.29.4.19#SE2321000016-LAB1)</a></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-5678"
      }],
      "practitioner" : {
        "display" : "Lars Labbläkare"
      },
      "organization" : {
        "reference" : "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
      }
    }
  }]
}

```
