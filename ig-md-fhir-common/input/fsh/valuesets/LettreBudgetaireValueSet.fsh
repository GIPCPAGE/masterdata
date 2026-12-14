// =============================================
// ValueSet: Lettre budgétaire
// =============================================

ValueSet: LettreBudgetaireVS
Id: lettre-budgetaire-vs
Title: "Lettre budgétaire ValueSet"
Description: "ValueSet des lettres budgétaires de l'instruction M21 (Tome 1, Annexe 2). Utilisé pour qualifier le budget auquel se rattache un secteur budgétaire, un centre de responsabilité ou une unité fonctionnelle."
* ^version = "1.0.0"
* ^status = #active
* ^experimental = false
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* include codes from system LettreBudgetaireCS
