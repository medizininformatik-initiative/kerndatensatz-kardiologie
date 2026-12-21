# MII VS Kardio EKG Prozedur [SNOMED CT] - MII IG Modul Kardio DE v2027.0.0

## ValueSet: MII VS Kardio EKG Prozedur [SNOMED CT] (Experimentell) 

 **References** 

* [MII PR Kardio EKG Durchführung](StructureDefinition-mii-pr-kardio-ekg-durchfuehrung.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unsupported Code System Version)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mii-vs-kardio-ekg-prozedur-snomedct",
  "language" : "de",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-kardio/ValueSet/mii-vs-kardio-ekg-prozedur-snomedct",
  "version" : "2027.0.0",
  "name" : "MII_VS_Kardio_EKG_Prozedur_SNOMEDCT",
  "title" : "MII VS Kardio EKG Prozedur [SNOMED CT]",
  "status" : "draft",
  "experimental" : true,
  "date" : "2025-09-30",
  "publisher" : "Medizininformatik-Initiative",
  "contact" : [{
    "name" : "Medizininformatik-Initiative",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.medizininformatik-initiative.de"
    },
    {
      "system" : "email",
      "value" : "office@medizininformatik-initiative.de"
    }]
  }],
  "description" : "SNOMED CT Codes für verschieden EKG-Prozeduren.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "version" : "http://snomed.info/sct/11000274103/version/20261115",
      "filter" : [{
        "property" : "concept",
        "op" : "is-a",
        "value" : "29303009"
      }]
    }]
  }
}

```
