// =============================================
// Exemple : lettres budgétaires d'une entité juridique
// =============================================
// L'entité juridique est celle de l'exemple du socle commun (CHU Dijon), désignée par son numéro FINESS : l'exemple du
// socle n'appartient pas à ce package, une référence littérale ne s'y résoudrait pas, et l'API publie l'entité juridique
// d'un tenant par son FINESS. La lettre E est retenue sur deux périodes successives ; la lettre K est retirée de la liste
// en 2022.

Instance: ExempleLettreBudgetaireEntiteJuridique
InstanceOf: CPageLettreBudgetaireEntiteJuridiqueProfile
Usage: #example
Title: "Exemple — lettres budgétaires d'une entité juridique"
Description: "Lettres budgétaires retenues par une entité juridique, avec leurs informations propres (code transmis au comptable public, code sur 3 caractères, SIRET, créancier SEPA, numéro client de paiement en ligne, talon optique)."
* id = "lettre-budgetaire-entite-juridique-exemple"
* url = "https://www.cpage.fr/ig/masterdata/cpage/ValueSet/lettre-budgetaire-entite-juridique-exemple"
* name = "LettreBudgetaireEntiteJuridiqueExemple"
* title = "Lettres budgétaires du CHU Dijon"
* description = "Lettres de la nomenclature nationale retenues par le CHU Dijon, avec leurs informations propres."
* status = #active
* experimental = true
* extension[entiteJuridique].valueReference.identifier.system = "https://finess.esante.gouv.fr"
* extension[entiteJuridique].valueReference.identifier.value = "210780581"
* extension[entiteJuridique].valueReference.display = "CHU Dijon Bourgogne"
* compose.include.system = Canonical(LettreBudgetaireCS)

* compose.include.concept[0].code = #E
* compose.include.concept[=].display = "EHPAD ETAB.HEBERG PERS.AGEES DEPENDANTES"
* compose.include.concept[=].extension[dateDebutValidite].valueDate = "2019-01-01"
* compose.include.concept[=].extension[dateFinValidite].valueDate = "2022-12-31"
* compose.include.concept[=].extension[codeTg].valueString = "E0"
* compose.include.concept[=].extension[code3c].valueString = "E00"
* compose.include.concept[=].extension[siret].valueString = "73282932000074"
* compose.include.concept[=].extension[numeroTipi].valueString = "000123"

* compose.include.concept[+].code = #E
* compose.include.concept[=].display = "EHPAD ETAB.HEBERG PERS.AGEES DEPENDANTES"
* compose.include.concept[=].extension[dateDebutValidite].valueDate = "2023-01-01"
* compose.include.concept[=].extension[codeTg].valueString = "E0"
* compose.include.concept[=].extension[code3c].valueString = "E00"
* compose.include.concept[=].extension[siret].valueString = "73282932000074"
* compose.include.concept[=].extension[icsSepa].valueString = "FR12ZZZ123456"
* compose.include.concept[=].extension[numeroTipi].valueString = "000123"
* compose.include.concept[=].extension[numeroTalonOptique].valueString = "042"

* compose.include.concept[+].code = #K
* compose.include.concept[=].display = "PHARMACIE"
* compose.include.concept[=].extension[dateDebutValidite].valueDate = "2019-01-01"
* compose.include.concept[=].extension[dateFinValidite].valueDate = "2022-12-31"
* compose.include.concept[=].extension[codeTg].valueString = "K0"
* compose.include.concept[=].extension[code3c].valueString = "K00"
