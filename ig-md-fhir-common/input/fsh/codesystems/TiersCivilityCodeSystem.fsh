// =============================================
// CodeSystem: Civilité
// =============================================

CodeSystem: TiersCivilityCS
Id: tiers-civility-cs
Title: "Civilité"
Description: "Codes de civilité, alignés sur la table des civilités de la GEF (ECIVI). Utilisé pour les débiteurs de Catégorie de tiers = 01 (Personne physique)."
* ^version = "2.0.0"
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^count = 3
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"

* #M "Monsieur" "Monsieur"
* #MME "Madame" "Madame"
* #MLLE "Mademoiselle" "Mademoiselle"
