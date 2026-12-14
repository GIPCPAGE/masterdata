// =============================================
// Extensions : Entité Juridique (Common IG)
// =============================================
// Extensions génériques applicables à toute entité juridique hospitalière.
// Champs spécifiques CPage (receveur, TVA, statut juridique, CPCM, catégorie PMSI, CEDEX, localisation DOM/TOM,
// numéros émetteur...) → ig-md-fhir-cpage (cpage-ej-*).
// Source Oracle : STR.CHO

// ── Code APE / NAF (CAPECH) ───────────────────────────────────────────────────

Extension: EJCodeApeExtension
Id: ej-code-ape
Title: "Code APE (Activité Principale Exercée)"
Description: "Code APE ou NAF de l'établissement selon la nomenclature INSEE (CAPECH — 5 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Code APE (CAPECH)"

// ── Organismes sociaux de portée CORE (CNAVCH / IRCACH / URNOCH / URCOCH / URLICH) ────────────────────────────────

Extension: EJOrganismesPatronauxExtension
Id: ej-organismes-patronaux
Title: "Organismes sociaux (CNAVTS, IRCANTEC, URSSAF)"
Description: """
Numéros d'identification auprès des organismes sociaux de portée CORE : section CNAVTS (CNAVCH), IRCANTEC (IRCACH) et
URSSAF (numéro URNOCH, code URCOCH, libellé URLICH). Les autres organismes (accident du travail, retraite
complémentaire, CNRACL, CAMARCA) sont de portée CPAGE (IG CPage, `cpage-ej-organismes-patronaux`).
"""
Context: Organization

* extension contains
    cnavts   0..1 MS and
    ircantec 0..1 MS and
    urssaf   0..1 MS

* extension[cnavts].value[x] only string
* extension[cnavts].valueString ^maxLength = 10
* extension[cnavts] ^short = "N° section CNAVTS (CNAVCH — 10 chars)"

* extension[ircantec].value[x] only string
* extension[ircantec].valueString ^maxLength = 13
* extension[ircantec] ^short = "N° IRCANTEC (IRCACH — 13 chars)"

* extension[urssaf].extension contains
    numero  0..1 MS and
    code    0..1 MS and
    libelle 0..1 MS
* extension[urssaf].extension[numero].value[x] only string
* extension[urssaf].extension[numero].valueString ^maxLength = 15
* extension[urssaf].extension[numero] ^short = "N° URSSAF (URNOCH — 15 chars)"
* extension[urssaf].extension[code].value[x] only string
* extension[urssaf].extension[code].valueString ^maxLength = 4
* extension[urssaf].extension[code] ^short = "Code URSSAF (URCOCH — 4 chars)"
* extension[urssaf].extension[libelle].value[x] only string
* extension[urssaf].extension[libelle].valueString ^maxLength = 15
* extension[urssaf].extension[libelle] ^short = "Libellé URSSAF (URLICH — 15 chars)"
* extension[urssaf] ^short = "URSSAF (numéro / code / libellé)"
