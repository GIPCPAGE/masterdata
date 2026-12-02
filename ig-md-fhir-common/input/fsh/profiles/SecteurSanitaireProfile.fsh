// =============================================
// Profil : Secteur sanitaire
// =============================================
// Hérite de StructureHospitaliereOrganizationProfile (parent FR Core : FRCoreOrganizationProfile).
//
// Secteur sanitaire de CPage (liste SSSA), auquel une entité géographique appartient (champ
// ETA.SSSA_SESASSA, extension eg-secteur-sanitaire de l'entité géographique, qui le référence). Administré
// comme une structure, sans place dans la hiérarchie : ni parent ni membre.
//
// Attributs Master Data → FHIR (réutilisation maximale de FR Core) :
//   identifiant          → identifier[strHId]                (hérité du profil socle)
//   code_interne         → identifier[ssCode]                (code SSSA, 3 caractères, toujours saisi)
//   libelle              → name
//   libelle_reduit       → alias + extension[shortName]      (FR Core short-name)
//   date_debut/fin_validite → extension[usePeriod]           (organization-period, hérité de FR Core)
//   libelle_diffusion    → extension[libelleDiffusion]       (strh-libelle-diffusion, hérité du profil socle)

Profile: SecteurSanitaireProfile
Parent: StructureHospitaliereOrganizationProfile
Id: strh-secteur-sanitaire-profile
Title: "Secteur sanitaire"
Description: """
Profil FHIR R4 représentant un secteur sanitaire : secteur de la liste CPage SSSA auquel une entité
géographique appartient. Le secteur sanitaire n'a pas de place dans la hiérarchie de la structure :
il n'a ni entité parente ni membre ; c'est l'entité géographique qui le désigne.

Type de structure activé par tenant : il ne fait pas partie du modèle minimal de la structure.

**Scope** : TENANT uniquement.
"""

// ── Identifiants ──────────────────────────────────────────────────────────────
// Slicing déjà défini par le profil socle (discriminator value:system) — ne pas redéclarer.

* identifier contains
    ssCode 1..1 MS

* identifier[ssCode].system = "https://www.cpage.fr/ig/masterdata/common/identifiers/ss-code" (exactly)
* identifier[ssCode].value 1..1 MS
* identifier[ssCode].value ^maxLength = 3
* identifier[ssCode] ^short = "Code du secteur sanitaire (SSSA, 3 caractères)"

// ── Type organisationnel ──────────────────────────────────────────────────────
// Organization.type n'est pas slicé par FR Core : slicing déclaré ici.
// Code propre à CPage, absent du système FR Core fr-core-cs-v2-3307 (binding de type : example).

* type 1..* MS
* type ^slicing.discriminator.type = #value
* type ^slicing.discriminator.path = "coding.code"
* type ^slicing.rules = #open

* type contains secteurSanitaireType 1..1 MS
* type[secteurSanitaireType].coding.system = "https://hl7.fr/ig/fhir/core/CodeSystem/fr-core-cs-v2-3307" (exactly)
* type[secteurSanitaireType].coding.code = #SECTEUR-SANITAIRE (exactly)
* type[secteurSanitaireType] ^short = "Type : secteur sanitaire (SECTEUR-SANITAIRE)"

// ── Dénomination ─────────────────────────────────────────────────────────────

* name ^short = "Libellé du secteur sanitaire (40 caractères)"

* alias 0..1 MS
* alias ^short = "Libellé réduit (20 caractères)"

// Libellé réduit et période de validité : extensions FR Core héritées du parent
* extension[shortName] MS
* extension[shortName] ^short = "Libellé réduit, extension FR Core short-name"
* extension[usePeriod] MS
* extension[usePeriod] ^short = "Période de validité du secteur sanitaire (date de début et de fin)"

// ── Hiérarchie ────────────────────────────────────────────────────────────────
// Hors de la hiérarchie de la structure : pas d'entité parente.

* partOf 0..0
