// =============================================
// Profil : Lettres budgétaires d'une entité juridique (ValueSet)
// =============================================
// Ressource Master Data LETTRE_BUDGETAIRE_ENTITE_JURIDIQUE. Les lettres de la nomenclature nationale que retient une
// entité juridique sont publiées en un ValueSet par entité juridique, qui sélectionne des concepts du CodeSystem
// lettre-budgetaire-cs. Pas de source Oracle propre : la sélection remplace la restriction des lettres que les
// systèmes tenaient localement. Les informations que le budget du référentiel CPage porte pour chaque lettre sont
// ajoutées par l'IG CPage (CPageLettreBudgetaireEntiteJuridiqueProfile).
//
//   tenant (entité juridique)   → extension[entiteJuridique]
//   lettre                      → compose.include.concept.code
//   libellé de la lettre        → compose.include.concept.display (celui de la lettre nationale, jamais saisi)
//   date_debut_validite         → compose.include.concept.extension[dateDebutValidite]
//   date_fin_validite           → compose.include.concept.extension[dateFinValidite]

Profile: LettreBudgetaireEntiteJuridiqueProfile
Parent: ValueSet
Id: lettre-budgetaire-entite-juridique-profile
Title: "Lettres budgétaires d'une entité juridique"
Description: """
ValueSet des lettres budgétaires retenues par une entité juridique, qui sélectionne des concepts du CodeSystem
`lettre-budgetaire-cs` (nomenclature nationale de l'instruction M21). Il ne contient aucune lettre propre à l'entité
juridique : la lettre et son libellé sont ceux de la nomenclature nationale.

Chaque concept porte la période pendant laquelle l'entité juridique retient la lettre. Une lettre retirée de la liste
garde son historique et reçoit une date de fin de validité.
"""

* extension contains
    LBEJEntiteJuridiqueExtension named entiteJuridique 1..1 MS

* compose 1..1 MS
* compose.include 1..1 MS
* compose.include.system 1..1 MS
* compose.include.system = Canonical(LettreBudgetaireCS)
* compose.include.concept 1..* MS
* compose.include.concept.code 1..1 MS
* compose.include.concept.display MS
* compose.include.concept.extension contains
    LBEJDateDebutValiditeExtension named dateDebutValidite 1..1 MS and
    LBEJDateFinValiditeExtension named dateFinValidite 0..1 MS
