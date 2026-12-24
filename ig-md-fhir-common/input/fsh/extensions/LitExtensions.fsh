// =============================================
// Extensions : Lit (Common IG)
// =============================================
// Source Oracle : PAT.LLI

// La période de validité du lit est portée par l'extension commune aux entités physiques
// strh-periode-validite (StrHPeriodeValiditeExtension.fsh) : pas d'extension propre.

Extension: LitCodeValiditeExtension
Id: lit-code-validite
Title: "Code de validité du lit"
Description: "Code de validité (VALILL : I=Invalide / V=Valide)."
Context: Location
* value[x] only code
* valueCode from EGCodeValiditeVS (required)
* valueCode ^short = "Code validité (VALILL)"

// Type de lit (CARALL) : liste propre à CPage, définie dans l'IG CPage seul (TypeLitCS, extension
// cpage-lit-type-lit du profil CPageLitProfile), décision PB-Q03 du type de lit.

Extension: LitIndicateurSeancesExtension
Id: lit-indicateur-seances
Title: "Lit de séances"
Description: "Indique si le lit est dédié aux séances (LISELL : O=true / N=false)."
Context: Location
* value[x] only boolean
* valueBoolean ^short = "Lit de séances (LISELL)"

Extension: LitDateIndisponibiliteExtension
Id: lit-date-indisponibilite
Title: "Date d'indisponibilité du lit"
Description: "Date à partir de laquelle le lit est indisponible (DAINLL — optionnel)."
Context: Location
* value[x] only date
* valueDate ^short = "Date d'indisponibilité (DAINLL)"

Extension: LitTypeAutorisationExtension
Id: lit-type-autorisation
Title: "Type d'autorisation du lit"
Description: "Type d'autorisation associé au lit (REACLL — 3 chars)."
Context: Location
* value[x] only string
* valueString ^short = "Type autorisation (REACLL)"
