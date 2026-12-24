// =============================================
// Profil CPage : Lit (PAT.LLI)
// =============================================

Profile: CPageLitProfile
Parent: LitProfile
Id: cpage-lit-profile
Title: "Lit (CPage)"
Description: """
Profil CPage du lit d'hospitalisation.

Hérite de `LitProfile` (ig-md-fhir-common) et ajoute le type de lit (`CARALL`), liste propre à CPage
définie dans cet IG seul (`TypeLitCS` / `TypeLitVS`).
"""

* extension contains
    CPageLitTypeLitExtension named typeLit 0..1 MS

* extension[typeLit] ^short = "Type de lit (CARALL), liste CPage TypeLitVS"
