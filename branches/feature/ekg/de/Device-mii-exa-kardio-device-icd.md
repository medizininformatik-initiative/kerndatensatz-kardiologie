# MII EXA Kardio Device ICD - MII IG Modul Kardio DE v2027.0.0-ballot

## Beispiel Device: MII EXA Kardio Device ICD

Language: de

Profil: [MII PR Kardio Device](StructureDefinition-mii-pr-kardio-device.md)

**status**: Active

**manufacturer**: Medtronic

**type**: Implantierbarer Defibrillator

**patient**: Beispielpatient



## Resource Content

```json
{
  "resourceType" : "Device",
  "id" : "mii-exa-kardio-device-icd",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-kardio/StructureDefinition/mii-pr-kardio-device"]
  },
  "language" : "de",
  "status" : "active",
  "manufacturer" : "Medtronic",
  "type" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "version" : "http://snomed.info/sct/11000274103/version/20261115",
      "code" : "72506001",
      "display" : "Implantierbarer Defibrillator"
    }]
  },
  "patient" : {
    "display" : "Beispielpatient"
  }
}

```
