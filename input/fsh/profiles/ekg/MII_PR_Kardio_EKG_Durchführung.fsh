Profile: MII_PR_Kardio_EKG_Durchfuehrung
Id: mii-pr-kardio-ekg-durchfuehrung
Parent: https://www.medizininformatik-initiative.de/fhir/core/modul-prozedur/StructureDefinition/Procedure
Title: "MII PR Kardio EKG Durchführung"
Description: "Profil zur Erfassung der Durchführung eines EKG."

* insert PR_CS_VS_Version
* insert Publisher

* ^language = #de
* ^status = #draft
* ^experimental = true
* ^date = "2026-11-06"

* category.coding[sct] = $sct#165197003 // Diagnostic assessment (procedure)

* code 1.. MS
* code.coding 1.. MS
* code.coding.system 1.. MS
* code.coding.version 1.. MS
* code.coding.code 1.. MS
* code.coding[sct] from MII_VS_Kardio_EKG_Prozedur_SNOMEDCT (required)

* subject only Reference(Patient)

* performedDateTime MS
* performedPeriod MS

* bodySite.coding[snomed-ct] = $sct#80891009 // Heart structure (body structure)

* usedReference 1.. MS
* usedReference only Reference(MII_PR_Kardio_EKG_Geraet_VMD)
* usedReference ^short = "Verwendetes EKG-Gerät"

* report MS
* report only Reference(MII_PR_Kardio_EKG_Referenz)
* report ^short = "Referenz auf die bei der Durchführung erzeugten EKG-Daten"
* report ^comment = "Verknüpft die Durchführung mit der Referenz auf die (Roh-)Daten. Die Verknüpfung erfolgt nur in dieser Richtung (Procedure -> DocumentReference), nicht zusätzlich über DocumentReference.context.related."