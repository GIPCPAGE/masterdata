// =============================================
// Profil CPage : Lettres budgétaires d'une entité juridique (STR.SBUD)
// =============================================

Profile: CPageLettreBudgetaireEntiteJuridiqueProfile
Parent: LettreBudgetaireEntiteJuridiqueProfile
Id: cpage-lettre-budgetaire-entite-juridique-profile
Title: "Lettres budgétaires d'une entité juridique (CPage)"
Description: """
Profil CPage des lettres budgétaires d'une entité juridique.

Hérite de `LettreBudgetaireEntiteJuridiqueProfile` (ig-md-fhir-common) et ajoute, sur chaque concept, les informations
que le budget du référentiel CPage (table `SBUD`) porte pour la lettre :
- le code transmis au comptable public (`LBTGBUD`) et le code sur 3 caractères (`LB3BUD`), obligatoires ;
- le SIRET (`SIREBUD`), l'identifiant de créancier SEPA (`IDCSBUD`), le numéro client de paiement en ligne
  (`TIPIBUD`) et le numéro de talon optique (`NUMEBUD`), facultatifs.

Colonnes Oracle citées d'après le DDL de la table d'historique `SBUD_H`, qui copie celles de `SBUD`. Les autres
colonnes de `SBUD` (libellés, date de fin, sections de financement) ne sont pas portées : le libellé est celui de la
lettre nationale et le budget lui-même reste géré par le référentiel.
"""

* compose.include.concept.extension contains
    CPageLBEJCodeTgExtension named codeTg 1..1 MS and
    CPageLBEJCode3cExtension named code3c 1..1 MS and
    CPageLBEJSiretExtension named siret 0..1 MS and
    CPageLBEJIcsSepaExtension named icsSepa 0..1 MS and
    CPageLBEJNumeroTipiExtension named numeroTipi 0..1 MS and
    CPageLBEJNumeroTalonOptiqueExtension named numeroTalonOptique 0..1 MS
