// =============================================
// ValueSet : Statut juridique de l'entité juridique (CHO.STATCH)
// =============================================
// Tous les codes de la TRE_R72 (statut juridique FINESS) de l'ANS. Le ValueSet de l'ANS n'est pas publié dans le
// package ans.fr.terminologies (CodeSystem seul) : ce ValueSet local en reprend les codes.

ValueSet: CPageEJStatutJuridiqueVS
Id: cpage-ej-statut-juridique-vs
Title: "Statut juridique de l'entité juridique"
Description: "Statuts juridiques FINESS (STATCH) : tous les codes de la nomenclature TRE_R72 de l'ANS."
* ^experimental = false
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* include codes from system $tre-r72-statut-juridique
