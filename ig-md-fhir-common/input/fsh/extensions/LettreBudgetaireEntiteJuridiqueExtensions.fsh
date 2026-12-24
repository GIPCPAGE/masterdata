// =============================================
// Extensions : Lettres budgétaires d'une entité juridique
// =============================================
// Socle de la ressource LETTRE_BUDGETAIRE_ENTITE_JURIDIQUE : les lettres de la nomenclature nationale
// (CodeSystem lettre-budgetaire-cs) que retient une entité juridique. Elle est publiée en un ValueSet par entité
// juridique, qui sélectionne des concepts du CodeSystem. L'entité juridique propriétaire se porte sur le ValueSet,
// et la période pendant laquelle une lettre est retenue sur chaque concept : un ValueSet n'a pas d'équivalent natif.

Extension: LBEJEntiteJuridiqueExtension
Id: lbej-entite-juridique
Title: "Entité juridique propriétaire des lettres budgétaires"
Description: """
Entité juridique (tenant) dont le ValueSet liste les lettres budgétaires retenues. Une entité juridique a un seul
ValueSet de lettres budgétaires ; ses secteurs budgétaires, centres de responsabilité et unités fonctionnelles ne
peuvent porter que les lettres qu'il contient.
"""
Context: ValueSet

* value[x] only Reference(EntiteJuridiqueProfile)
* valueReference 1..1 MS
* valueReference ^short = "Entité juridique propriétaire du ValueSet"

Extension: LBEJDateDebutValiditeExtension
Id: lbej-date-debut-validite
Title: "Début de validité d'une lettre budgétaire retenue"
Description: """
Date de début de la période pendant laquelle l'entité juridique retient la lettre. La période est contenue dans les
périodes de la lettre dans la nomenclature nationale : elle ne commence pas avant la lettre nationale. Une même
lettre peut être retenue sur plusieurs périodes successives, sans chevauchement.
"""
Context: ValueSet.compose.include.concept

* value[x] only date
* valueDate 1..1 MS
* valueDate ^short = "Début de validité de la lettre retenue (AAAA-MM-JJ)"

Extension: LBEJDateFinValiditeExtension
Id: lbej-date-fin-validite
Title: "Fin de validité d'une lettre budgétaire retenue"
Description: """
Date de fin de la période pendant laquelle l'entité juridique retient la lettre ; absente tant que la période est
ouverte. Une lettre retirée de la liste de l'entité juridique garde son historique et reçoit une date de fin : elle
n'est jamais supprimée.
"""
Context: ValueSet.compose.include.concept

* value[x] only date
* valueDate 1..1 MS
* valueDate ^short = "Fin de validité de la lettre retenue (AAAA-MM-JJ)"
