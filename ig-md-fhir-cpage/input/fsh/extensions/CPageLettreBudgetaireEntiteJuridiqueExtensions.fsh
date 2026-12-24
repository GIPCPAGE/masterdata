// =============================================
// Extensions CPage : Lettres budgétaires d'une entité juridique (STR.SBUD)
// =============================================
// Informations que le budget du référentiel CPage (table STR.SBUD) porte pour chaque lettre et que la nomenclature
// nationale n'a pas : elles sont propres à l'entité juridique et ne se déduisent pas de la lettre. Elles se portent
// sur le concept du ValueSet de l'entité juridique (profil LettreBudgetaireEntiteJuridiqueProfile du socle commun).
// Colonnes Oracle citées d'après le DDL de la table d'historique STR.SBUD_H, qui copie celles de STR.SBUD.

Extension: CPageLBEJCodeTgExtension
Id: cpage-lbej-code-tg
Title: "Code de la lettre transmis au comptable public"
Description: """
Code de la lettre transmis au comptable public (table SBUD, colonne LBTGBUD, 2 caractères). Obligatoire. Proposé à
partir de la lettre (la lettre suivie de `0`) et modifiable : il n'est pas déduit de la nomenclature nationale.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Code transmis au comptable public (SBUD.LBTGBUD — 2 caractères)"
* valueString ^maxLength = 2

Extension: CPageLBEJCode3cExtension
Id: cpage-lbej-code-3c
Title: "Code de la lettre sur 3 caractères"
Description: """
Code de la lettre sur 3 caractères (table SBUD, colonne LB3BUD). Obligatoire. Proposé à partir de la lettre (la lettre
suivie de `00`) et modifiable. Unique parmi les lettres d'une entité juridique sur des périodes qui se chevauchent : la
table historique le déclare unique et refuserait toute la transaction de redescente sinon.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Code sur 3 caractères (SBUD.LB3BUD — 3 caractères)"
* valueString ^maxLength = 3

Invariant: cpage-lbej-siret-14-chiffres
Description: "Le SIRET comporte 14 chiffres."
Severity: #error
Expression: "matches('^[0-9]{14}$')"

Extension: CPageLBEJSiretExtension
Id: cpage-lbej-siret
Title: "SIRET transmis au comptable public"
Description: """
SIRET transmis au comptable public pour la lettre (table SBUD, colonne SIREBUD, 14 chiffres). Facultatif. Sa clé de
contrôle (algorithme de Luhn) est vérifiée à l'écriture par Master Data, pas par ce profil.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString obeys cpage-lbej-siret-14-chiffres
* valueString ^short = "SIRET (SBUD.SIREBUD — 14 chiffres)"
* valueString ^maxLength = 14

Extension: CPageLBEJIcsSepaExtension
Id: cpage-lbej-ics-sepa
Title: "Identifiant de créancier SEPA"
Description: """
Identifiant de créancier SEPA (ICS) de la lettre (table SBUD, colonne IDCSBUD, 13 caractères). Facultatif.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Identifiant de créancier SEPA (SBUD.IDCSBUD — 13 caractères)"
* valueString ^maxLength = 13

Invariant: cpage-lbej-tipi-6-chiffres
Description: "Le numéro client de paiement en ligne comporte 6 chiffres."
Severity: #error
Expression: "matches('^[0-9]{6}$')"

Extension: CPageLBEJNumeroTipiExtension
Id: cpage-lbej-numero-tipi
Title: "Numéro client de paiement en ligne"
Description: """
Identifiant de collectivité, numéro client du service de paiement en ligne des titres (table SBUD, colonne TIPIBUD,
6 chiffres). Facultatif. Master Data le complète à gauche par des zéros jusqu'à 6 chiffres : la valeur publiée a
toujours 6 chiffres.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString obeys cpage-lbej-tipi-6-chiffres
* valueString ^short = "Numéro client de paiement en ligne (SBUD.TIPIBUD — 6 chiffres)"
* valueString ^maxLength = 6

Extension: CPageLBEJNumeroTalonOptiqueExtension
Id: cpage-lbej-numero-talon-optique
Title: "Numéro de talon optique"
Description: """
Numéro imprimé sur le talon optique des avis de sommes à payer (table SBUD, colonne NUMEBUD, 3 caractères).
Facultatif.
"""
Context: ValueSet.compose.include.concept

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Numéro de talon optique (SBUD.NUMEBUD — 3 caractères)"
* valueString ^maxLength = 3
