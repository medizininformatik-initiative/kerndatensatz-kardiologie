Instance: mii-exa-kardio-ekg-geraet-mortara
InstanceOf: MII_PR_Kardio_EKG_Geraet_VMD
Title: "MII EXA Kardio EKG Geraet Mortara"
Description: "Beispiel eines EKG Gerätes der Firma Mortara Instruments"
Usage: #example

* language = #de
* definition.reference = "DeviceDefinition/mii-exa-kardio-ekg-geraetedefinition-mortara"
* status = #active
* manufacturer = "Mortara Instrument, Inc."
* deviceName[nutzername].name = "EKG Raum 1"
* deviceName[nutzername].type = #user-friendly-name
* deviceName[modellname].name = "ELI 380"
* deviceName[modellname].type = #model-name
* serialNumber = "123456789"
* version.type.text = "Software"
* version.value = "2.3.1"
// * location.display = "Klinik für Kardiologie, EKG-Funktionsbereich"
// * type.coding[0] = $mdc-with-version#69797 "MDC_DEV_ECG_MDS"
* type.coding = $mdc-with-version#69798 "MDC_DEV_ECG_VMD"
* parent.display = "Ein MDS Device"
