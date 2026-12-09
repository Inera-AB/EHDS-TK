// Exempel: provsvar från GetLaboratoryOrderOutcome 4.2 som dokument (SEEHDSBundleLab)
// och dess metadata i dokumentspåret (SEEHDSDocumentReferenceLab).
// Resurserna i dokumentet refererar varandra med urn:uuid enligt FHIR:s dokumentregler.

Alias: $ex-pat  = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01
Alias: $ex-comp = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e02
Alias: $ex-dr   = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e03
Alias: $ex-obs1 = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04
Alias: $ex-obs2 = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05
Alias: $ex-spec = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06
Alias: $ex-lab  = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07
Alias: $ex-vg   = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08
Alias: $ex-sign = urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09
Alias: $NPU     = http://npu-terminology.org

Instance: SEEHDSBundleLabExample
InstanceOf: SEEHDSBundleLab
Usage: #example
Title: "Exempel: provsvar som dokument (GetLaboratoryOrderOutcome 4.2)"
Description: "Ett provsvar med två analyser i klinisk kemi, signerat av ansvarig läkare. Visar Composition, DiagnosticReport, Observation, Specimen, Patient, Organization och PractitionerRole i ett dokument. Provenance ligger utanför dokumentet, se SEEHDSProvenanceLabExample."
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f"
* type = #document
* timestamp = "2026-12-01T10:05:00+01:00"
* entry[composition].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e02"
* entry[composition].resource = SEEHDSCompositionLabExample
* entry[diagnosticReport].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e03"
* entry[diagnosticReport].resource = SEEHDSDiagnosticReportLabExample
* entry[patient].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* entry[patient].resource = SEEHDSLabPatientInline
* entry[observation][0].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04"
* entry[observation][0].resource = SEEHDSObservationLabHbExample
* entry[observation][1].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05"
* entry[observation][1].resource = SEEHDSObservationLabKreaExample
* entry[specimen].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"
* entry[specimen].resource = SEEHDSLabSpecimenInline
* entry[organization][0].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
* entry[organization][0].resource = SEEHDSLabOrgUnitInline
* entry[organization][1].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08"
* entry[organization][1].resource = SEEHDSLabCareProviderInline
* entry[practitionerRole].fullUrl = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09"
* entry[practitionerRole].resource = SEEHDSLabSignerInline

Instance: SEEHDSCompositionLabExample
InstanceOf: SEEHDSCompositionLab
Usage: #inline
* identifier.system = "urn:oid:1.2.752.129.2.1.2.1"
* identifier.value = "LAB-2026-000123"
* status = #final
* type = $LOINC#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* date = "2026-12-01T09:40:00+01:00"
* author.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09"
* title = "Provsvar klinisk kemi"
* custodian.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e08"
* attester[legalAuthenticator].mode = #legal
* attester[legalAuthenticator].time = "2026-12-01T09:45:00+01:00"
* attester[legalAuthenticator].party.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e09"
* section[0].title = "Blodstatus och njurfunktion"
* section[0].code = $LOINC#18719-5 "Chemistry studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B-Hemoglobin</td><td>141 g/L</td></tr><tr><td>P-Kreatinin</td><td>118 µmol/L (H)</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04"
* section[0].entry[1].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05"

Instance: SEEHDSDiagnosticReportLabExample
InstanceOf: SEEHDSDiagnosticReportLab
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e02"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.2.1"
* identifier[0].value = "LAB-2026-000123"
* status = #final
* category[0] = http://terminology.hl7.org/CodeSystem/v2-0074#CH "Chemistry"
* code.coding[reportType] = $LOINC#11502-2 "Laboratory report"
* code.text = "Klinisk kemi"
* subject.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* effectiveDateTime = "2026-12-01T07:55:00+01:00"
* issued = "2026-12-01T09:40:00.000+01:00"
* performer[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
* specimen[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"
* result[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e04"
* result[1].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e05"

Instance: SEEHDSObservationLabHbExample
InstanceOf: SEEHDSObservationLab
Usage: #inline
* status = #final
* category[laboratory] = $obs-category#laboratory
* code = $NPU#NPU28309 "B—Haemoglobin; mass c. = ? g/L"
* code.text = "B-Hemoglobin"
* subject.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* effectiveDateTime = "2026-12-01T07:55:00+01:00"
* performer[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
* valueQuantity = 141 'g/L' "g/L"
* referenceRange[0].low = 117 'g/L' "g/L"
* referenceRange[0].high = 153 'g/L' "g/L"
* specimen.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"

Instance: SEEHDSObservationLabKreaExample
InstanceOf: SEEHDSObservationLab
Usage: #inline
* status = #final
* category[laboratory] = $obs-category#laboratory
* code = $NPU#NPU04998 "P—Creatininium; subst.c.(enz.) = ? µmol/L"
* code.text = "P-Kreatinin"
* subject.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* effectiveDateTime = "2026-12-01T07:55:00+01:00"
* performer[0].reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"
* valueQuantity = 118 'umol/L' "µmol/L"
* interpretation = http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation#H "High"
* referenceRange[0].low = 45 'umol/L' "µmol/L"
* referenceRange[0].high = 90 'umol/L' "µmol/L"
* specimen.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e06"

Instance: SEEHDSLabSpecimenInline
InstanceOf: $SpecimenEuLab
Usage: #inline
* identifier.system = "urn:oid:1.2.752.129.2.1.2.1"
* identifier.value = "PROV-778899"
* type = $SCT#119297000 "Blood specimen"
* type.text = "Venblod"
* subject.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e01"
* collection.collectedDateTime = "2026-12-01T07:55:00+01:00"

Instance: SEEHDSLabPatientInline
InstanceOf: SEEHDSPatient
Usage: #inline
* identifier[personnummer].value = "191212121212"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* birthDate = "1912-12-12"

Instance: SEEHDSLabOrgUnitInline
InstanceOf: SEEHDSOrganization
Usage: #inline
* identifier[hsaid].value = "SE2321000016-LAB1"
* name = "Klinisk kemi, Exempelsjukhuset"

Instance: SEEHDSLabCareProviderInline
InstanceOf: SEEHDSOrganization
Usage: #inline
* identifier[hsaid].value = "SE2321000016-15CQ"
* name = "Exempelregionen"

Instance: SEEHDSLabSignerInline
InstanceOf: SEEHDSPractitionerRole
Usage: #inline
* identifier[hsaid].value = "SE2321000016-5678"
* practitioner.display = "Lars Labbläkare"
* organization.reference = "urn:uuid:5b2f3c4d-1a2b-4c3d-8e9f-0a1b2c3d4e07"

Instance: SEEHDSProvenanceLabExample
InstanceOf: SEEHDSProvenance
Usage: #example
Title: "Exempel: Provenance för provsvarsdokumentet"
Description: "Informationsägarskap för provsvaret. Provenance ligger i metadataskiktet och returneras med DocumentReference via _revinclude=Provenance:target, inte inuti dokumentet."
* target[0] = Reference(SEEHDSDocumentReferenceLabExample)
* recorded = "2026-12-01T09:40:00+01:00"
* agent[custodian].type = http://terminology.hl7.org/CodeSystem/provenance-participant-type#custodian "Custodian"
* agent[custodian].who.identifier.system = $hsaid-se
* agent[custodian].who.identifier.value = "SE2321000016-15CQ"
* agent[custodian].who.display = "Exempelregionen"
* agent[author].type = http://terminology.hl7.org/CodeSystem/provenance-participant-type#author "Author"
* agent[author].who.identifier.system = $hsaid-se
* agent[author].who.identifier.value = "SE2321000016-5678"
* agent[author].who.display = "Lars Labbläkare"
* agent[author].onBehalfOf.identifier.system = $hsaid-se
* agent[author].onBehalfOf.identifier.value = "SE2321000016-LAB1"
* agent[author].onBehalfOf.display = "Klinisk kemi, Exempelsjukhuset"

Instance: SEEHDSDocumentReferenceLabExample
InstanceOf: SEEHDSDocumentReferenceLab
Usage: #example
Title: "Exempel: metadata för provsvarsdokumentet (MHD)"
Description: "DocumentReference som ITI-67 returnerar för provsvaret i SEEHDSBundleLabExample. Dokumentet hämtas från content.attachment.url med ITI-68."
* masterIdentifier.system = "urn:ietf:rfc:3986"
* masterIdentifier.value = "urn:uuid:9d6c1e2f-3a4b-4c5d-9e6f-7a8b9c0d1e2f"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.2.1"
* identifier[0].value = "LAB-2026-000123"
* status = #current
* type = $LOINC#11502-2 "Laboratory report"
* category = $eehrxf-priority-category#Laboratory-Reports "medical test results, including laboratory and other diagnostic results and related reports"
* subject = Reference(SEEHDSPatientExample)
* date = "2026-12-01T09:40:00+01:00"
* author[0].identifier.system = $hsaid-se
* author[0].identifier.value = "SE2321000016-5678"
* author[0].display = "Lars Labbläkare"
* authenticator.identifier.system = $hsaid-se
* authenticator.identifier.value = "SE2321000016-5678"
* custodian.identifier.system = $hsaid-se
* custodian.identifier.value = "SE2321000016-15CQ"
* custodian.display = "Exempelregionen"
* content[0].attachment.contentType = #application/fhir+json
* content[0].attachment.url = "https://api.example.se/fhir/Bundle/SEEHDSBundleLabExample"
* content[0].attachment.creation = "2026-12-01T09:40:00+01:00"
* context.period.start = "2026-12-01T07:55:00+01:00"
* context.period.end = "2026-12-01T07:55:00+01:00"
