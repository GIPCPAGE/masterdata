// =============================================
// Aliases pour IG CPage (spécifique)
// =============================================

// HL7 standard terminologies
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203

// Référence vers l'IG parent (Tiers générique - ig.mdm.fhir.common)
// NOTE: Ces alias seront résolus via la dépendance déclarée dans sushi-config.yaml
Alias: $tiers-profile = https://www.cpage.fr/ig/masterdata/tiers/StructureDefinition/tiers-profile

// Statut juridique : TRE_R72 de l'ANS, publiée par Master Data sous l'identité de la terminologie nationale
// (CodeSystem et ValueSet de même URL). Non définie dans les IG.
Alias: $tre-r72-statut-juridique = https://mos.esante.gouv.fr/NOS/TRE_R72-FinessStatutJuridique/FHIR/TRE-R72-FinessStatutJuridique
