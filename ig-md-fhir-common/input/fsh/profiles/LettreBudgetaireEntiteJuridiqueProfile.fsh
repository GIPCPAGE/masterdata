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
//   libellé court de la lettre  → compose.include.concept.designation (usage SNOMED 900000000000013009, celui de la lettre
//                                 nationale, jamais saisi) : le module qui reçoit la lettre crée sa ligne en une fois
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

Le concept porte aussi les deux libellés de la lettre nationale (`display` pour le libellé complet, désignation d'usage pour
le libellé court), pour qu'un système qui reçoit la lettre puisse la créer sans relire la nomenclature nationale.

Chaque concept porte la période pendant laquelle l'entité juridique retient la lettre. Une lettre retirée de la liste
garde son historique et reçoit une date de fin de validité. Une lettre retenue sur plusieurs périodes disjointes figure
une fois par période : le même code apparaît alors plusieurs fois dans `compose.include.concept`, chaque occurrence avec
sa propre période. Ce ValueSet sert à publier ces périodes, pas à être expansé (`$expand` rendrait le code en double).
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
* compose.include.concept.designation 0..1 MS
* compose.include.concept.designation.language = #fr-FR
* compose.include.concept.designation.use 1..1 MS
* compose.include.concept.designation.use = http://snomed.info/sct#900000000000013009
* compose.include.concept.designation.value 1..1 MS
* compose.include.concept.extension contains
    LBEJDateDebutValiditeExtension named dateDebutValidite 1..1 MS and
    LBEJDateFinValiditeExtension named dateFinValidite 0..1 MS
