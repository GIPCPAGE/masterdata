Cet Implementation Guide (IG) FHIR R4 définit les profils et extensions
**spécifiques à CPage** pour le Master Data Management (MDM) hospitalier : les
Tiers et les structures hospitalières (Entité Juridique,
Entité Géographique, Unité Fonctionnelle).

Il n'est pas autonome : il **hérite** de l'[IG Socle Commun](https://www.cpage.fr/ig/masterdata/common/)
(`ig.mdm.fhir.common`, déclaré en dépendance `dev` dans `sushi-config.yaml`), qui
porte déjà les profils génériques, les contraintes FR Core et la majorité des
extensions. Ce guide n'ajoute que ce qui est propre au système CPage : les champs
issus des tables Oracle historiques `STR.CHO`, `STR.ETA` et `STR.UFO`.

### Architecture multi-IG

```text
FR Core 2.2.0 (HL7 France)
  FRCoreOrganizationEtablissementProfile, FRCoreOrganizationUFProfile
        │
        ▼
IG Socle Commun (ig-md-fhir-common)
  TiersProfile, FournisseurProfile, DebiteurProfile,
  EntiteJuridiqueProfile, EntiteGeographiqueProfile, UFProfile
  + extensions génériques et hiérarchie structure hospitalière (GHT, Pôle,
    Centre de Responsabilité, Service, Centre d'Activité, Secteur...)
        │
        ▼
IG CPage (ce guide)
  CPageEntiteJuridiqueProfile, CPageEntiteGeographiqueProfile, CPageUFProfile,
  CPageSecteurBudgetaireProfile, CPageLettreBudgetaireEntiteJuridiqueProfile, CPageLitProfile
  + terminologies CPage (paramètres applicatifs, type de lit)
```

Chaque profil CPage a pour unique responsabilité d'ajouter les extensions
manquantes issues du legacy Oracle CPage ; il n'entre jamais en contradiction avec
son parent commun et ne redéfinit rien de ce que celui-ci porte déjà (identifiants,
adresse, hiérarchie organisationnelle, etc.).

### Catalogue des profils

| Profil CPage | Parent (IG commun) | Table Oracle source | Fiabilité du mapping |
|---|---|---|---|
| `CPageEntiteJuridiqueProfile` | `EntiteJuridiqueProfile` | `STR.CHO` | Commentaires FSH uniquement |
| `CPageEntiteGeographiqueProfile` | `EntiteGeographiqueProfile` | `STR.ETA` | Commentaires FSH uniquement |
| `CPageUFProfile` | `UFProfile` | `STR.UFO` | Commentaires FSH uniquement |
| `CPageSecteurBudgetaireProfile` | `SecteurBudgetaireProfile` | `SSBU` | Modèle Master Data uniquement (aucun DDL ni export de SSBU) |
| `CPageLettreBudgetaireEntiteJuridiqueProfile` | `LettreBudgetaireEntiteJuridiqueProfile` | `SBUD` | DDL de `SBUD_H`, qui copie les colonnes de `SBUD` |
| `CPageLitProfile` | `LitProfile` | `PAT.LLI` | Type de lit (`CARALL`), liste CPage `TypeLitVS` |
| `CPageParametresApplicatifProfile` | *(aucun — `Parent: Parameters`)* | *(aucune — source Java `master-data-api`)* | Voir [Paramètres techniques](parametres-techniques.html) |

Pour les trois profils de structure hospitalière, aucun export DDL équivalent n'existe pour `STR.CHO`,
`STR.ETA` ou `STR.UFO` dans ce dépôt : le mapping restitue fidèlement les
commentaires déjà présents dans le FSH, sans pouvoir les confronter à un schéma
Oracle indépendant. Cette différence de niveau de confiance est rappelée à chaque
section du document de mapping détaillé.

#### CPageEntiteJuridiqueProfile

Ajoute, depuis `STR.CHO`, le receveur comptable (raison sociale, adresse, compte
bancaire en IBAN seul avec BIC et domiciliation, poste comptable, téléphones), les
numéros d'organismes patronaux de portée CPAGE (accident du travail, retraite
complémentaire, CAMARCA, CNRACL ; CNAVTS, IRCANTEC et URSSAF sont dans l'IG commun), le statut juridique (code de la
TRE_R72), le numéro CPCM, la catégorie PMSI, la localisation DOM/TOM, les numéros
émetteur, le code CEDEX de l'adresse, les horaires, le numéro de lot, le code canton, le code région, les lettres et comptes budgétaires de
TVA, les codes ASAP (catégorie et nature juridique du centre hospitalier et de la
trésorerie) et deux indicateurs (M22, TPG). Le RIB découpé, l'indicateur BIC et les
taux de TVA récupérable ne sont pas publiés : ils restent gérés par le référentiel
CPage. Le profil
parent `EntiteJuridiqueProfile` (IG commun) porte déjà, indépendamment de CPage, le
rattachement à un GHT et la liste des Centres de Responsabilité membres — ce guide
ne les redéfinit pas.

#### CPageEntiteGeographiqueProfile

Ajoute, depuis `STR.ETA`, les 14 dates d'activation T2A par type de séjour
(MCO/HAD, SSR, PSY, Long séjour, chacune en Externe et en Hospitalisation, pour les
bases de remboursement et pour la facturation individuelle), les paramètres de TVA
et quatre coefficients tarifaires (prudentiel, MCO, CFISC, SEGUR).

#### CPageUFProfile

Ajoute, depuis `STR.UFO`, les trois modules métier historiques : **MAL** (lits,
étiquettes, options cliniques, fermetures automatiques, PMSI), **ECO** (TVA,
magasin, UF prestataire, paramètres comptables) et **PER** (personnel/RH,
indicateurs de paie).

#### CPageSecteurBudgetaireProfile

Ajoute, depuis `SSBU`, le code de l'établissement de rattachement du secteur
(`ETA_NUETET`), copie du lien de hiérarchie (`partOf`) qui fait foi. Le profil parent
`SecteurBudgetaireProfile` (IG commun) porte le reste : identité administrative,
URSSAF, lettre budgétaire, rattachement à une entité géographique ou à un groupement
hospitalier. Le mapping vient du modèle Master Data : aucun DDL de `SSBU` n'existe dans ce dépôt.

#### CPageLettreBudgetaireEntiteJuridiqueProfile

Profil d'un `ValueSet` : les lettres de la nomenclature nationale des lettres budgétaires que retient une entité
juridique. Le profil parent `LettreBudgetaireEntiteJuridiqueProfile` (IG commun) porte l'entité juridique
propriétaire, la sélection de concepts du CodeSystem `lettre-budgetaire-cs` et la période de chaque lettre retenue.
Ce profil ajoute, sur chaque concept, six informations que le budget du référentiel CPage (`SBUD`) porte pour la
lettre et que la nomenclature nationale n'a pas :

| Extension | Colonne `SBUD` | Contenu | Cardinalité |
|---|---|---|---|
| `cpage-lbej-code-tg` | `LBTGBUD` | code transmis au comptable public (2 caractères) | 1..1 |
| `cpage-lbej-code-3c` | `LB3BUD` | code sur 3 caractères, unique parmi les lettres de l'entité juridique | 1..1 |
| `cpage-lbej-siret` | `SIREBUD` | SIRET (14 chiffres) | 0..1 |
| `cpage-lbej-ics-sepa` | `IDCSBUD` | identifiant de créancier SEPA (13 caractères) | 0..1 |
| `cpage-lbej-numero-tipi` | `TIPIBUD` | numéro client de paiement en ligne (6 chiffres) | 0..1 |
| `cpage-lbej-numero-talon-optique` | `NUMEBUD` | numéro de talon optique (3 caractères) | 0..1 |

Les colonnes sont citées d'après le DDL de la table d'historique `SBUD_H`, qui copie celles de `SBUD`. Les libellés,
la date de fin et les sections de financement de `SBUD` ne sont pas portés : le libellé est celui de la lettre
nationale, et le budget lui-même reste géré par le référentiel.

#### CPageParametresApplicatifProfile

Profil d'une nature différente des cinq précédents : il ne spécialise aucun
profil du socle commun (`Parent: Parameters`, ressource FHIR standard) et sa
terminologie ne vient pas d'Oracle mais de deux énumérations Java du code
applicatif `master-data-api`. Représente un paramètre de configuration
fonctionnelle centralisé (durée de session, taux de TVA, timeout de connecteur...) —
CPage ou **legacy** —, avec gestion optionnelle de périodes de validité
successives. Voir la page dédiée
[Paramètres techniques](parametres-techniques.html) pour le détail complet.

### Terminologies CPage

| CodeSystem | Codes | Rôle |
|---|---|---|
| `CPageParametresApplicatifTypeCodeSystem` | `A`/`S`/`U`/`C`/`D`/`P` | Type fonctionnel d'un paramètre applicatif (source : `TypeParametreEnum`, `master-data-api`) |
| `CPageParametresApplicatifTypeDonneeCodeSystem` | `B`/`D`/`I`/`S`/`F`/`C` | Type de la valeur d'un paramètre applicatif (source : `TypeDonneeEnum`, `master-data-api`) |
| `TypeLitCS` (`type-lit-cs`) | `A`/`B`/`C`/`H`/`I`/`P`/`R`/`S`/`U` | Type de lit (énumération du module patient CPage, colonne `PAT.LLI.CARALL`), liste propre à CPage publiée par `master-data-api` ; son ValueSet est `TypeLitVS` (`type-lit-vs`) |

Chaque CodeSystem est accompagné d'un ValueSet `required` du même nom.

### Mapping Oracle → FHIR détaillé

Le tableau ci-dessus donne un résumé de premier niveau. Le mapping complet,
colonne Oracle par colonne, avec le niveau de vérification et les points de
vigilance identifiés pour chaque profil, est maintenu dans
[`LEGACY_SUPPORT.md`](https://github.com/GIPCPAGE/masterdata/blob/master/ig-md-fhir-cpage/LEGACY_SUPPORT.md)
à la racine du dépôt source. Toute décision d'implémentation ou de migration doit
s'y référer directement plutôt qu'à ce résumé.

### Limitations connues

Les contraintes de longueur (`maxLength`) et de motif sur les champs `string` de
cet IG ne sont, à ce jour, documentées que dans les annotations `^short` des
extensions CPage, pas appliquées comme contrainte FHIR de validation. Voir
[`FSH-LIMITATIONS.md`](https://github.com/GIPCPAGE/masterdata/blob/master/ig-md-fhir-cpage/FSH-LIMITATIONS.md)
pour le détail technique et les solutions FSH disponibles (`^maxLength`,
Invariant).

### Ressources de conformité

L'ensemble des profils, extensions, terminologies et exemples publiés par cet IG
est disponible sur la page [Ressources de conformité](artifacts.html).
