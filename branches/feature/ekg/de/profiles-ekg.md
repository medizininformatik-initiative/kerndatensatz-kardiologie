# Profile: EKG-Metadaten - MII IG Modul Kardio DE v2027.0.0-ballot

* [**Table of Contents**](toc.md)
* **Profile: EKG-Metadaten**

## Profile: EKG-Metadaten

Diese Gruppe umfasst Metadaten und technische Informationen zu EKG-Aufnahmen. **Die Rohdaten eines EKGs werden hier nicht in FHIR abgebildet** (dafür gibt es geeignetere Formate, wie zum Beispiel DICOM), abgebildet werden Metadaten und Referenzen. Die Abbildung der EKG-Metadaten mit Referenz auf die Rohdaten ermöglicht das Auffinden und Beantragen von EKG-Daten für Datennutzungsprojekte.

Die Modellierung ist angelehnt an das Domain Information Model der Normenfamilie ISO/IEEE 11073 und verwendet auch ihre Nomenklatur.

## Disclaimer

Die aufgelisteten Profile befinden sich in einem frühen experimentellen alpha-Status und sollten aktuell noch nicht implementiert werden. Eine Ausarbeitung der Profile erfolgt zukünftig im Rahmen der weiteren Umsetzungsstufen des Moduls Kardiologie.

## Profile

### MII PR Kardio EKG Durchführung — StructureDefinition

**Zweck:** Profil zur Erfassung der Durchführung eines EKG.

**Parent:** Procedure (MII Kerndatensatz-Modul Prozedur)

**Diff:**

* `category` enthält SNOMED CT Code 165197003 (Diagnostic assessment)
* `code` aus ValueSet `MII_VS_Kardio_EKG_Prozedur_SNOMEDCT` (required)
* `subject` ist auf Patienten-Referenz beschränkt
* `performedDateTime` und `performedPeriod` als Must-Support
* `bodySite` enthält SNOMED CT Code 80891009 (Heart structure)
* `usedReference` ist auf Referenz auf `MII_PR_Kardio_EKG_Geraet` beschränkt
* `report` verweist auf `MII_PR_Kardio_EKG_Referenz` (Must-Support)

### MII PR Kardio EKG Kanal — StructureDefinition

**Zweck:** Abbildung eines EKG-Kanals (I, II, III, V1-V6, aVR, aVL, aVF).

**Parent:** Device

**Diff:**

* `type` enthält MDC-Code 69799 (MDC_DEV_ECG_CHAN)
* `property` gesliced für Kanalbezeichnung (MDC_ATTR_CHAN_NUM_LOGICAL)
* `property[kanalbezeichnung].valueCode` aus ValueSet `MII_VS_Kardio_EKG_Kanaele_MDC` (required)
* `parent` Referenz auf `MII_PR_Kardio_EKG_Geraet` (Must-Support)

### MII PR Kardio EKG Referenz — StructureDefinition

**Zweck:** Referenzierung der an einem externen Ort gespeicherten EKG-Rohdaten, analog zu bildgebenden Verfahren über eine Datei- oder Netzwerk-URL.

**Parent:** DocumentReference

**Diff:**

* `type` auf LOINC 11524-6 fixiert
* `subject`, `date` und `content` als Must-Support
* `author` auf Referenz auf `MII_PR_Kardio_EKG_Geraet` beschränkt
* `context.period` (Zeitraum der Aufzeichnung) als Must-Support
* `content.attachment.contentType` als Must-Support; empfohlene Formate im ValueSet `MII_VS_Kardio_EKG_Dateiformat`
* `content.attachment.url` als Must-Support

### MII PR Kardio EKG Geraet — StructureDefinition

**Zweck:** Profil eines EKG-Gerätes.

**Parent:** Device

**Diff:**

* `manufacturer`, `modelNumber`, `serialNumber`, `version` und `location` als Must-Support
* `deviceName` gesliced nach `type`: `nutzername` (user-friendly-name, z.B. "EKG Raum 1") und `modellname` (model-name, z.B. "ELI 380")
* `type` aus ValueSet `MII_VS_Kardio_Objekte_Geraete_MDC` (required)

### MII PR Kardio EKG Geraetedefinition — StructureDefinition

**Zweck:** Gerätedefinition eines EKG-Gerätes.

**Parent:** DeviceDefinition

**Diff:**

* `manufacturer[x]` und `deviceName` als Must-Support

### MII PR Kardio EKG Annotation — StructureDefinition

**Zweck:** Erfassung von EKG-Annotationen und Interpretationen z.B. Intervalle, Zeiten, Rhythmus etc.

**Parent:** Observation

**Diff:**

* `category` enthält `vital-signs`
* `code.coding[mdc]` aus ValueSet `MII_VS_Kardio_Metriken_EKG_Annotationen_MDC` (required), optional zusätzlich `code.coding[sct]` aus `MII_VS_Kardio_EKG_Annotation_SNOMEDCT`
* `partOf` verweist auf `MII_PR_Kardio_EKG_Durchfuehrung`
* `subject` ist auf Patienten-Referenz beschränkt
* `effective[x]` (dateTime, Period, instant) als Must-Support
* `value[x]` als `Quantity` (UCUM) oder `string`; fehlt ein Wert, ist `dataAbsentReason` anzugeben
* `device` auf `MII_PR_Kardio_EKG_Geraet` bzw. `MII_PR_Kardio_EKG_Kanal` beschränkt
* `derivedFrom` enthält Referenz auf `MII_PR_Kardio_EKG_Referenz` (EKG Rohdaten)

-------

**Hinweis:** Auf dieser Seite enthaltene Links führen auf die Artifact-Übersicht zur Ressource inkl. Verlinkung von Abhängigkeiten, Beispiel-Ressourcen und verwendeten Terminologien.

