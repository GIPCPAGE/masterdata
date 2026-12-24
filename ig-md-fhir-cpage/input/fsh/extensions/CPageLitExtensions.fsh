// =============================================
// Extensions CPage du lit (PAT.LLI)
// =============================================

// ── Type de lit (CARALL) ──────────────────────────────────────────────────────
// Liste propre à CPage, sans équivalent national : définie dans l'IG CPage seul (décision PB-Q03 du type de lit).

Extension: CPageLitTypeLitExtension
Id: cpage-lit-type-lit
Title: "Type de lit"
Description: "Type de lit (CARALL, lettre unique) : énumération du module patient CPage, liée au ValueSet TypeLitVS."
Context: Location

* value[x] only code
* valueCode from TypeLitVS (required)
* valueCode ^short = "Type de lit (CARALL)"
