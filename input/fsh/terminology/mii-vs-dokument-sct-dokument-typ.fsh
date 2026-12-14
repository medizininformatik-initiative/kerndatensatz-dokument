ValueSet: MII_VS_Dokument_SCT_Dokument_Typ
Id: mii-vs-dokument-sct-dokument-typ
Title: "MII VS Dokument SCT Dokument Typ"
Description: "SNOMED CT ValueSet zum Typ eines Dokuments"
* insert VS_Header($mii-vs-dokument-sct-dokument-typ)
* insert SnomedLicense
* include codes from system $SCT|http://snomed.info/sct/11000274103/version/20261115 where concept descendant-of #229059009 // Report (record artifact), Document type code