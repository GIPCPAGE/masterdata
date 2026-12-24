// =============================================
// Extensions : Entité Géographique (Common IG)
// =============================================
// Champs génériques issus de STR.ETA applicables à tout site hospitalier.

// ── Code de validité (INVAET) ────────────────────────────────────────────────

Extension: EGCodeValiditeExtension
Id: eg-code-validite
Title: "Code de validité du site"
Description: "Code de validité du site géographique (INVAET : I=Invalide / V=Valide)."
Context: Organization

* value[x] only code
* valueCode from EGCodeValiditeVS (required)
* valueCode ^short = "Code validité (INVAET)"

ValueSet: EGCodeValiditeVS
Id: eg-code-validite-vs
Title: "Code de validité de la structure hospitalière"
Description: "Codes de validité d'une entité de la structure hospitalière : Invalide ou Valide. La valeur F (fictive) de CPage n'est pas reprise dans Master Data (MS-636)."
* ^experimental = false
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* EGCodeValiditeCS#I "Invalide"
* EGCodeValiditeCS#V "Valide"

CodeSystem: EGCodeValiditeCS
Id: eg-code-validite-cs
Title: "Code de validité de la structure hospitalière"
Description: "Code de validité d'une entité de la structure hospitalière : I=Invalide, V=Valide. La valeur F (fictive) de CPage n'est pas reprise dans Master Data (MS-636)."
* ^experimental = false
* ^caseSensitive = true
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* #I "Invalide"
* #V "Valide"

// ── Secteur sanitaire (SSSA_SESASSA) ─────────────────────────────────────────

Extension: EGSecteurSanitaireExtension
Id: eg-secteur-sanitaire
Title: "Secteur sanitaire"
Description: "Secteur sanitaire auquel appartient le site (SSSA_SESASSA — FK table SSSA). Le secteur sanitaire est une ressource de la structure : l'extension le référence, comme les autres rattachements de la structure."
Context: Organization

* value[x] only Reference(SecteurSanitaireProfile)
* valueReference ^short = "Secteur sanitaire"

// ── Code NAF (CNAFET) ────────────────────────────────────────────────────────

Extension: EGCodeNafExtension
Id: eg-code-naf
Title: "Code NAF du site"
Description: "Code NAF (Nomenclature des Activités Françaises) du site géographique (CNAFET — 6 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Code NAF (CNAFET)"

// ── Libellé de localisation (LILOET) ──────────────────────────────────────────

Extension: EGLibelleLocalisationExtension
Id: eg-libelle-localisation
Title: "Libellé de localisation"
Description: "Libellé descriptif de la localisation du site (LILOET — 40 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Libellé de localisation (LILOET)"

// ── Indicateur SAE (DSAEET) ───────────────────────────────────────────────────

Extension: EGIndicateurSaeExtension
Id: eg-indicateur-sae
Title: "Déclaration SAE séparée"
Description: "Indique si ce site doit être déclaré séparément dans la SAE (DSAEET : O=true / N=false)."
Context: Organization

* value[x] only boolean
* valueBoolean ^short = "Déclaration SAE séparée (DSAEET)"

// ── Horaires d'ouverture (HORAIRES_OUVERTURE) ─────────────────────────────────

Extension: EGHorairesExtension
Id: eg-horaires
Title: "Horaires d'ouverture"
Description: "Horaires d'ouverture du site géographique (HORAIRES_OUVERTURE — 38 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Horaires d'ouverture"

// ── Coefficient géographique T2A (CGEOET) ────────────────────────────────────

Extension: EGCoeffGeoT2AExtension
Id: eg-coeff-geo-t2a
Title: "Coefficient géographique T2A"
Description: """
Coefficient géographique utilisé dans le calcul des tarifs T2A (CGEOET — entre 1 et 2).
Applicable aux établissements MCO/SSR/PSY soumis à la tarification à l'activité.
"""
Context: Organization

* value[x] only decimal
* valueDecimal ^short = "Coefficient géographique T2A (CGEOET, entre 1,0000 et 2,0000)"

// ── Coefficient de transition T2A (CTRAET) ───────────────────────────────────

Extension: EGCoeffTransitionT2AExtension
Id: eg-coeff-transition-t2a
Title: "Coefficient de transition T2A"
Description: "Coefficient de transition utilisé dans le calcul des tarifs T2A (CTRAET — entre 0 et 2)."
Context: Organization

* value[x] only decimal
* valueDecimal ^short = "Coefficient de transition T2A (CTRAET, entre 0,0000 et 2,0000)"
