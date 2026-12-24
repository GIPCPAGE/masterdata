// =============================================
// Extensions CPage : Entité Juridique (STR.CHO)
// =============================================
// Extensions spécifiques CPage pour le profil CPageEntiteJuridiqueProfile : receveur, organismes patronaux, TVA, ASAP,
// M22, TPG, et les extensions de portée CPAGE auparavant dans l'IG commun (statut juridique, CPCM, catégorie PMSI,
// code CEDEX de l'adresse, localisation DOM/TOM, numéros émetteur).

// ── Receveur comptable ────────────────────────────────────────────────────────
// Bloc complet du receveur comptable de l'établissement.

Extension: CPageEJReceveurExtension
Id: cpage-ej-receveur
Title: "Receveur comptable de l'établissement"
Description: """
Informations du receveur comptable de l'établissement hospitalier (table STR.CHO).
Contient les coordonnées postales, le compte bancaire (IBAN en un seul champ, BIC, domiciliation) et les contacts du
receveur. Le RIB découpé (code banque, code guichet, numéro de compte, clé RIB) n'est pas publié : le référentiel CPage
le calcule à partir de l'IBAN à la redescente, et fixe l'indicateur de traitement du BIC (TBICCH).
"""
Context: Organization

* extension contains
    raisonSociale  1..1 MS and
    adresse        1..1 MS and
    compte         1..1 MS and
    posteComptable 0..1 MS and
    telephone      0..1 MS and
    telephoneCompl 0..1 MS

// Raison sociale (RAISCH)
* extension[raisonSociale].value[x] only string
* extension[raisonSociale].valueString 1..1
* extension[raisonSociale] ^short = "Raison sociale du receveur (RAISCH — 40 chars)"

// Adresse (AD1RCH/AD2RCH/AD3RCH/BUDRCH/COP_NCPOPO2) ; la commune référencée se porte par le code INSEE (BUDRCH s'en déduit)
* extension[adresse].value[x] only Address
* extension[adresse].valueAddress 1..1
* extension[adresse].valueAddress.line 0..3
* extension[adresse].valueAddress.line ^short = "Lignes adresse (AD1RCH/AD2RCH/AD3RCH)"
* extension[adresse].valueAddress.city 1..1
* extension[adresse].valueAddress.city ^short = "Ville (BUDRCH)"
* extension[adresse].valueAddress.postalCode 1..1
* extension[adresse].valueAddress.postalCode ^short = "Code postal (COP_NCPOPO2)"
* extension[adresse].valueAddress.country = "FR"
* extension[adresse].valueAddress.extension contains https://hl7.fr/ig/fhir/core/StructureDefinition/fr-core-address-insee-code named inseeCode 1..1 MS
* extension[adresse].valueAddress.extension[inseeCode] ^short = "Commune du receveur (code INSEE, extension FR Core fr-core-address-insee-code)"
* extension[adresse] ^short = "Adresse postale du receveur"

// Compte bancaire (CIBACH/CBICCH/CCPRCH) : IBAN en un seul champ, donnée sensible (jamais en clair dans les journaux).
// Le RIB découpé (CBARCH/CGURCH/CCBRCH/CCIRCH) et TBICCH ne sont pas publiés : calculés par le référentiel CPage.
* extension[compte].extension contains
    iban          1..1 MS and
    bic           0..1 MS and
    domiciliation 1..1 MS
* extension[compte].extension[iban].value[x] only string
* extension[compte].extension[iban].valueString 1..1
* extension[compte].extension[iban].valueString ^maxLength = 34
* extension[compte].extension[iban] ^short = "IBAN du receveur (CIBACH — 34 chars, IBAN français exigé)"
* extension[compte].extension[bic].value[x] only string
* extension[compte].extension[bic].valueString 1..1
* extension[compte].extension[bic].valueString ^maxLength = 11
* extension[compte].extension[bic] ^short = "Code BIC du receveur (CBICCH — 8 ou 11 chars)"
* extension[compte].extension[domiciliation].value[x] only string
* extension[compte].extension[domiciliation].valueString 1..1
* extension[compte].extension[domiciliation].valueString ^maxLength = 15
* extension[compte].extension[domiciliation] ^short = "Domiciliation du compte (CCPRCH — 15 chars)"
* extension[compte] ^short = "Compte bancaire du receveur (IBAN, BIC, domiciliation)"

// Poste comptable (POSCCH)
* extension[posteComptable].value[x] only string
* extension[posteComptable] ^short = "Poste comptable du receveur (POSCCH — 6 chars)"

// Téléphones (TELRCH / TELCCH)
* extension[telephone].value[x] only string
* extension[telephone] ^short = "Téléphone du receveur (TELRCH — 20 chars)"

* extension[telephoneCompl].value[x] only string
* extension[telephoneCompl] ^short = "Téléphone complémentaire du receveur (TELCCH — 20 chars)"

// ── Numéros organismes patronaux ──────────────────────────────────────────────

Extension: CPageEJOrganismesPatronauxExtension
Id: cpage-ej-organismes-patronaux
Title: "Numéros d'organismes patronaux"
Description: """
Numéros d'identification auprès des organismes sociaux et patronaux de portée CPAGE
(table STR.CHO — CACTCH, CRECCH, CAMACH, CNRACH). Les organismes de portée CORE (CNAVTS, IRCANTEC, URSSAF) sont portés
par l'extension `ej-organismes-patronaux` de l'IG commun.
"""
Context: Organization

* extension contains
    accidentTravail       0..1 MS and
    retraiteComplementaire 0..1 MS and
    camarca               0..1 MS and
    cnracl                0..1 MS

* extension[accidentTravail].value[x] only string
* extension[accidentTravail] ^short = "N° caisse accident du travail (CACTCH — 7 chars)"

* extension[retraiteComplementaire].value[x] only string
* extension[retraiteComplementaire] ^short = "N° retraite complémentaire (CRECCH — 6 chars)"

* extension[camarca].value[x] only string
* extension[camarca] ^short = "N° CAMARCA (CAMACH — 12 chars)"

* extension[cnracl].value[x] only string
* extension[cnracl] ^short = "N° CNRACL (CNRACH — 6 chars)"

// ── Paramètres TVA ────────────────────────────────────────────────────────────

Extension: CPageEJParametresTvaExtension
Id: cpage-ej-parametres-tva
Title: "Paramètres de TVA"
Description: """
Paramètres de TVA de l'établissement (table STR.CHO).
Lettres et comptes budgétaires de TVA exploitation et investissement. Les taux de TVA récupérable (exercice en cours et
suivant) restent gérés par le module CPage, hors Master Data.
"""
Context: Organization

* extension contains
    exploitationLettre      0..1 MS and
    exploitationCompte      0..1 MS and
    investissementLettre    0..1 MS and
    investissementCompte    0..1 MS

* extension[exploitationLettre].value[x] only string
* extension[exploitationLettre] ^short = "Lettre budgétaire TVA exploitation (LTVACH — 1 char)"

* extension[exploitationCompte].value[x] only string
* extension[exploitationCompte] ^short = "Compte TVA exploitation (CTVACH — 10 chars)"

* extension[investissementLettre].value[x] only string
* extension[investissementLettre] ^short = "Lettre budgétaire TVA investissement (LTVICH — 1 char)"

* extension[investissementCompte].value[x] only string
* extension[investissementCompte] ^short = "Compte TVA investissement (CTVICH — 10 chars)"

// ── Codes ASAP (CATGCH / NATJCH / CATTCH / NATTCH) ────────────────────────────

Extension: CPageEJAsapExtension
Id: cpage-ej-asap
Title: "Codes ASAP de l'entité juridique"
Description: """
Catégorie et nature juridique de tiers utilisées par l'export ASAP (PES v2), pour le centre hospitalier (CATGCH, NATJCH)
et pour la trésorerie (CATTCH, NATTCH). Les valeurs sont celles des nomenclatures de tiers du socle commun
(`tiers-category-vs`, `tiers-legal-nature-vs`). Valeurs par défaut du Master Data : centre hospitalier 27 et 09,
trésorerie 20 et 07.
"""
Context: Organization

* extension contains
    categorieCh        0..1 MS and
    natureJuridiqueCh  0..1 MS and
    categorieTg        0..1 MS and
    natureJuridiqueTg  0..1 MS

* extension[categorieCh].value[x] only CodeableConcept
* extension[categorieCh].valueCodeableConcept from TiersCategoryVS (required)
* extension[categorieCh] ^short = "Catégorie ASAP du centre hospitalier (CATGCH)"

* extension[natureJuridiqueCh].value[x] only CodeableConcept
* extension[natureJuridiqueCh].valueCodeableConcept from TiersLegalNatureVS (required)
* extension[natureJuridiqueCh] ^short = "Nature juridique ASAP du centre hospitalier (NATJCH)"

* extension[categorieTg].value[x] only CodeableConcept
* extension[categorieTg].valueCodeableConcept from TiersCategoryVS (required)
* extension[categorieTg] ^short = "Catégorie ASAP de la trésorerie (CATTCH)"

* extension[natureJuridiqueTg].value[x] only CodeableConcept
* extension[natureJuridiqueTg].valueCodeableConcept from TiersLegalNatureVS (required)
* extension[natureJuridiqueTg] ^short = "Nature juridique ASAP de la trésorerie (NATTCH)"

// ── Comptabilité M22 (CM22CH) ─────────────────────────────────────────────────

Extension: CPageEJComptabiliteM22Extension
Id: cpage-ej-comptabilite-m22
Title: "Comptabilité M22 activée"
Description: "Indique si l'établissement utilise la comptabilité M22 (CM22CH : O=true / N=false)."
Context: Organization

* value[x] only boolean
* valueBoolean ^short = "Comptabilité M22 (CM22CH)"

// ── Gestion par arrondissement (ARROCH) ───────────────────────────────────────

Extension: CPageEJIndicateurArrondissementExtension
Id: cpage-ej-indicateur-arrondissement
Title: "Gestion par arrondissement"
Description: "Indique si l'établissement est géré par arrondissement (ARROCH : O=true / N=false). Attribut de portée CPage, obligatoire dans CPage."
Context: Organization

* value[x] only boolean
* valueBoolean ^short = "Gestion par arrondissement (ARROCH)"

// ── Identifiant TPG (ITPGCH) ──────────────────────────────────────────────────

Extension: CPageEJIdentifiantTpgExtension
Id: cpage-ej-identifiant-tpg
Title: "Identifiant TPG"
Description: "Identifiant de la Trésorerie de Paiement et de Gestion (ITPGCH — 6 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Identifiant TPG (ITPGCH)"

// ── Statut juridique (STATCH) ─────────────────────────────────────────────────
// Valeur codée de la nomenclature TRE_R72 (statut juridique FINESS, publiée par Master Data sous l'identité de la
// terminologie de l'ANS) ; le libellé (LIBJCH) se déduit du code et n'est pas porté.

Extension: CPageEJStatutJuridiqueExtension
Id: cpage-ej-statut-juridique
Title: "Statut juridique de l'entité"
Description: "Statut juridique de l'établissement (STATCH), code de la nomenclature nationale TRE_R72 (code de 2 ou 3 caractères). Le libellé (LIBJCH) se déduit du code."
Context: Organization

* value[x] only CodeableConcept
* valueCodeableConcept 1..1 MS
* valueCodeableConcept from CPageEJStatutJuridiqueVS (required)
* valueCodeableConcept ^short = "Statut juridique (STATCH), code TRE_R72"

// ── Numéro CPCM (CPCMCH) ─────────────────────────────────────────────────────

Extension: CPageEJCodeCpcmExtension
Id: cpage-ej-code-cpcm
Title: "Numéro CPCM"
Description: "Numéro CPCM de l'établissement (CPCMCH — 13 chars)."
Context: Organization

* value[x] only string
* valueString ^short = "Numéro CPCM (CPCMCH)"

// ── Catégorie PMSI (CAPMCH) ───────────────────────────────────────────────────

Extension: CPageEJCategoriePmsiExtension
Id: cpage-ej-categorie-pmsi
Title: "Catégorie PMSI"
Description: """
Catégorie d'établissement PMSI (CAPMCH — 2 chars).
Valeurs autorisées : 10 | 20 | 21 | 22 | 30 | 40.
"""
Context: Organization

* value[x] only code
* valueCode from CPageEJCategoriePmsiVS (required)
* valueCode ^short = "Catégorie PMSI (CAPMCH)"

// ── Code CEDEX (COCECH) ───────────────────────────────────────────────────────
// Ni FR Core 2.2.0 ni FHIR R4 (Address, extensions ISO 21090 ADXP) ne portent de code CEDEX : extension CPage sur
// l'adresse. La mention CEDEX se déduit de la présence du code.

Invariant: cpage-ej-code-cedex-5-chiffres
Description: "Le code CEDEX comporte exactement 5 chiffres."
Severity: #error
Expression: "matches('^[0-9]{5}$')"

Extension: CPageEJCodeCedexExtension
Id: cpage-ej-code-cedex
Title: "Code CEDEX"
Description: "Code CEDEX de l'adresse (COCECH), exactement 5 chiffres (ex. 21033 pour « 21033 DIJON CEDEX »). Facultatif : la mention CEDEX de l'adresse se déduit de sa présence."
Context: Address

* value[x] only string
* valueString 1..1 MS
* valueString obeys cpage-ej-code-cedex-5-chiffres
* valueString ^short = "Code CEDEX (COCECH — 5 chiffres)"
* valueString ^maxLength = 5

// ── Localisation DOM/TOM (CDOMCH) ─────────────────────────────────────────────

Extension: CPageEJLocalisationDomTomExtension
Id: cpage-ej-localisation-dom-tom
Title: "Localisation DOM/TOM"
Description: """
Localisation de l'établissement dans les Départements et Régions d'Outre-Mer (CDOMCH).
Valeurs : 970 (Métropole) | 971 (Guadeloupe) | 972 (Martinique) | 973 (Guyane) | 974 (Réunion).
"""
Context: Organization

* value[x] only code
* valueCode from CPageEJLocalisationDomTomVS (required)
* valueCode ^short = "Code localisation DOM/TOM (CDOMCH)"

// ── Numéros émetteur (NNETCH / NNECCH) ────────────────────────────────────────

Extension: CPageEJNumerosEmetteurExtension
Id: cpage-ej-numeros-emetteur
Title: "Numéros émetteur EH"
Description: "Numéros émetteur de l'établissement hospitalier (NNETCH / NNECCH)."
Context: Organization

* extension contains
    emetteurEH      0..1 MS and
    emetteurCommun  0..1 MS

* extension[emetteurEH].value[x] only string
* extension[emetteurEH] ^short = "Numéro émetteur de l'EH (NNETCH — 6 chars)"

* extension[emetteurCommun].value[x] only integer
* extension[emetteurCommun] ^short = "Numéro émetteur commun à tous les EH (NNECCH)"

// ── Attributs simples de portée CPAGE (HORECH / NOLOCH / COCACH / CREGCH) ────────────────────────────────────

Extension: CPageEJHorairesExtension
Id: cpage-ej-horaires
Title: "Horaires de l'établissement"
Description: "Horaires d'ouverture de l'établissement (HORECH — 50 chars)."
Context: Organization

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Horaires de l'établissement (HORECH)"
* valueString ^maxLength = 50

Extension: CPageEJNumeroLotExtension
Id: cpage-ej-numero-lot
Title: "Numéro de lot"
Description: "Numéro de lot de l'établissement (NOLOCH — 1 char)."
Context: Organization

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Numéro de lot (NOLOCH)"
* valueString ^maxLength = 1

Extension: CPageEJCodeCantonExtension
Id: cpage-ej-code-canton
Title: "Code canton INSEE"
Description: "Code canton INSEE de l'établissement (COCACH — 2 chars)."
Context: Organization

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Code canton INSEE (COCACH)"
* valueString ^maxLength = 2

Extension: CPageEJCodeRegionExtension
Id: cpage-ej-code-region
Title: "Code région"
Description: "Code région de l'établissement (CREGCH — 2 chars)."
Context: Organization

* value[x] only string
* valueString 1..1 MS
* valueString ^short = "Code région (CREGCH)"
* valueString ^maxLength = 2
