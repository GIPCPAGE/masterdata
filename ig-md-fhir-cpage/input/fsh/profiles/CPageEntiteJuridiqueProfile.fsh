// =============================================
// Profil CPage : Entité Juridique
// Hérite de EntiteJuridiqueProfile (ig-md-fhir-common)
// =============================================
// Champs CPage-spécifiques issus de la table Oracle STR.CHO :
//
// Receveur comptable :
//   RAISCH/AD1-3RCH/BUDRCH/COP_NCPOPO2 → extension[receveur] (adresse)
//   CIBACH/CBICCH/CCPRCH                 → extension[receveur.compte] (IBAN en un seul champ, BIC, domiciliation)
//   CBARCH/CGURCH/CCBRCH/CCIRCH/TBICCH   → non publiés : le RIB découpé et l'indicateur BIC (V) sont calculés par
//                                          le référentiel CPage à partir de l'IBAN à la redescente (décision RS-04)
//   POSCCH                               → extension[receveur.posteComptable]
//   TELRCH/TELCCH                        → extension[receveur.telephones]
//
// Numéros sociaux :
//   CACTCH → extension[numerosOrganismesPatronaux.accidentTravail]
//   CRECCH → extension[numerosOrganismesPatronaux.retraiteComplementaire]
//   CNAVCH/IRCACH/URNOCH/URCOCH/URLICH → IG commun : extension[organismesPatronauxCommuns] (portée CORE)
//   CAMACH → extension[numerosOrganismesPatronaux.camarca]
//   CNRACH → extension[numerosOrganismesPatronaux.cnracl]
//
// TVA :
//   LTVACH/CTVACH/LTVICH/CTVICH → extension[parametresTva]
//   TVARCH/TVASCH               → non publiés : taux de TVA récupérable gérés par CPage, hors Master Data
//
// Divers CPage :
//   CM22CH  → extension[comptabiliteM22]
//   ARROCH  → extension[indicateurArrondissement]
//   ITPGCH  → extension[identifiantTpg]
//   CATGCH/NATJCH/CATTCH/NATTCH → extension[asap] (codes ASAP du centre hospitalier et de la trésorerie)
//
//   STATCH/LIBJCH → extension[statutJuridique] (code TRE_R72 ; le libellé se déduit du code)
//   CPCMCH        → extension[codeCpcm]
//   CAPMCH        → extension[categoriePmsi]
//   COCECH        → address.extension[codeCedex] (5 chiffres)
//   CDOMCH        → extension[localisationDomTom]
//   NNETCH/NNECCH → extension[numerosEmetteur]
//   HORECH        → extension[horaires]
//   NOLOCH        → extension[numeroLot]
//   COCACH        → extension[codeCanton] (code canton INSEE)
//   CREGCH        → extension[codeRegion]
//
// Cardinalités : tout élément publié dont la colonne STR.CHO est NOT NULL est obligatoire (1..1) : FINESS (NUFICH), code
// interne (NUCHCH), libellé (LICHCH), libellé réduit (LRCHCH), libellé très court (LBTCCH), FINESS siège (FISICH),
// catégorie d'établissement (SCET_CAETCET), adresse (code postal COP_NCPOPO, ville BUDCCH, commune), téléphone (NROTCH),
// M22 (CM22CH), localisation DOM/TOM (CDOMCH), receveur (RAISCH, adresse BUDRCH/COP_NCPOPO2, compte, domiciliation CCPRCH).

Profile: CPageEntiteJuridiqueProfile
Parent: EntiteJuridiqueProfile
Id: cpage-entite-juridique-profile
Title: "Entité Juridique (CPage)"
Description: """
Profil CPage pour l'entité juridique hospitalière.

Hérite de `EntiteJuridiqueProfile` (ig-md-fhir-common) et ajoute les champs
spécifiques CPage issus de la table Oracle `STR.CHO` :
- Receveur comptable (coordonnées, compte bancaire : IBAN, BIC, domiciliation, poste comptable)
- Numéros d'organismes patronaux de portée CPAGE (CNRACL, CAMARCA, retraite complémentaire, caisse AT) ; CNAVTS, IRCANTEC et URSSAF (portée CORE) sont dans l'IG commun
- Paramètres de TVA (lettres et comptes budgétaires exploitation/investissement)
- Codes ASAP (catégorie et nature juridique du centre hospitalier et de la trésorerie)
- Statut juridique (code TRE_R72), CPCM, catégorie PMSI, localisation DOM/TOM, numéros émetteur, code CEDEX de l'adresse, horaires, numéro de lot, code canton, code région
- Indicateurs CPage (M22, TPG)
"""

// ── Receveur comptable ────────────────────────────────────────────────────────

* extension contains
    CPageEJReceveurExtension             named receveur               1..1 MS and
    CPageEJStatutJuridiqueExtension      named statutJuridique        0..1 MS and
    CPageEJCodeCpcmExtension             named codeCpcm               0..1 MS and
    CPageEJCategoriePmsiExtension        named categoriePmsi          0..1 MS and
    CPageEJLocalisationDomTomExtension   named localisationDomTom     1..1 MS and
    CPageEJNumerosEmetteurExtension      named numerosEmetteur        0..1 MS and
    CPageEJHorairesExtension             named horaires               0..1 MS and
    CPageEJNumeroLotExtension            named numeroLot              0..1 MS and
    CPageEJCodeCantonExtension           named codeCanton             0..1 MS and
    CPageEJCodeRegionExtension           named codeRegion             0..1 MS and
    CPageEJOrganismesPatronauxExtension  named organismesPatronaux    0..1 MS and
    CPageEJParametresTvaExtension        named parametresTva          0..1 MS and
    CPageEJAsapExtension                 named asap                   0..1 MS and
    CPageEJComptabiliteM22Extension      named comptabiliteM22        1..1 MS and
    CPageEJIndicateurArrondissementExtension named indicateurArrondissement 1..1 MS and
    CPageEJIdentifiantTpgExtension       named identifiantTpg         0..1 MS

* extension[receveur]            ^short = "Receveur comptable (RAISCH + adresse + compte IBAN/BIC/domiciliation + téléphone)"
* extension[organismesPatronaux] ^short = "Numéros organismes patronaux de portée CPAGE (CNRACL, CAMARCA, retraite complémentaire, accident du travail)"
* extension[parametresTva]       ^short = "Paramètres TVA (lettres et comptes budgétaires)"
* extension[asap]                ^short = "Codes ASAP (CATGCH, NATJCH, CATTCH, NATTCH)"
* extension[comptabiliteM22]     ^short = "Comptabilité M22 activée (CM22CH : O/N)"
* extension[indicateurArrondissement] ^short = "Gestion par arrondissement (ARROCH : O/N)"
* extension[identifiantTpg]      ^short = "Identifiant TPG (ITPGCH)"
* extension[statutJuridique]     ^short = "Statut juridique (STATCH), code TRE_R72"
* extension[codeCpcm]            ^short = "Numéro CPCM (CPCMCH)"
* extension[categoriePmsi]       ^short = "Catégorie PMSI (CAPMCH : 10/20/21/22/30/40)"
* extension[localisationDomTom]  ^short = "Localisation DOM/TOM 970-974 (CDOMCH)"
* extension[numerosEmetteur]     ^short = "Numéros émetteur EH (NNETCH/NNECCH)"
* extension[horaires]            ^short = "Horaires (HORECH)"
* extension[numeroLot]           ^short = "Numéro de lot (NOLOCH)"
* extension[codeCanton]          ^short = "Code canton INSEE (COCACH)"
* extension[codeRegion]          ^short = "Code région (CREGCH)"

// ── Code CEDEX de l'adresse (COCECH) ──────────────────────────────────────────

* address.extension contains CPageEJCodeCedexExtension named codeCedex 0..1 MS
* address.extension[codeCedex] ^short = "Code CEDEX (COCECH), 5 chiffres ; la mention CEDEX se déduit de sa présence"

// ── Éléments obligatoires (colonnes STR.CHO NOT NULL) ─────────────────────────
// Resserrent les cardinalités du profil commun (0..1 -> 1..1) ; autorisé par le principe de substituabilité.

* identifier[finess] 1..1 MS
* identifier[finessHQ] 1..1 MS
* alias 2..2 MS
* extension[shortName] 1..1 MS
* extension[sae] 1..1 MS
* address 1..1 MS
* address.postalCode 1..1 MS
* address.city 1..1 MS
* address.extension[inseeCode] 1..1 MS
* telecom[telephone] 1..1 MS
