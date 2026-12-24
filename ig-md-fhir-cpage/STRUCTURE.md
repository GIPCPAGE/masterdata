# Structure du projet — ig-md-fhir-cpage

```text
ig-md-fhir-cpage/
├── sushi-config.yaml              # Config SUSHI : id, dépendances, pages, menu
├── README.md                      # Vue d'ensemble + quickstart
├── STRUCTURE.md                   # Ce fichier
├── LEGACY_SUPPORT.md              # Mapping détaillé Oracle → FHIR (par profil)
├── FSH-LIMITATIONS.md             # Limitation FSH/SUSHI (contraintes string)
└── input/
    ├── fsh/
    │   ├── profiles/                       # 5 fichiers, 1 profil chacun
    │   │   ├── CPageEntiteJuridiqueProfile.fsh    # Parent : EntiteJuridiqueProfile (commun)
    │   │   ├── CPageEntiteGeographiqueProfile.fsh # Parent : EntiteGeographiqueProfile (commun)
    │   │   ├── CPageUFProfile.fsh                 # Parent : UFProfile (commun)
    │   │   ├── CPageSecteurBudgetaireProfile.fsh  # Parent : SecteurBudgetaireProfile (commun)
    │   │   └── CPageLitProfile.fsh                # Parent : LitProfile (commun)
    │   ├── extensions/                     # 4 fichiers, 29 définitions Extension
    │   │   ├── CPageEntiteJuridiqueExtensions.fsh    # 16 extensions (receveur, organismes patronaux, TVA, ASAP, M22, TPG, statut juridique, CPCM, PMSI, CEDEX, DOM/TOM, numéros émetteur, horaires, lot, canton, région)
    │   │   ├── CPageEntiteGeographiqueExtensions.fsh # 3 extensions (dates T2A, coefficients, TVA)
    │   │   ├── CPageUFExtensions.fsh                 # 3 extensions (modules MAL / ECO / PER)
    │   │   ├── CPageSecteurBudgetaireExtensions.fsh  # 1 extension (code de l'établissement de rattachement)
    │   │   └── CPageLitExtensions.fsh                # 1 extension (type de lit, CARALL)
    │   ├── codesystems/                    # 5 fichiers (paramètres applicatifs, catégorie PMSI, localisation DOM/TOM, type de lit)
    │   ├── valuesets/                      # 6 fichiers, un par CodeSystem et le statut juridique (TRE_R72)
    │   ├── examples/                       # ExempleEntiteJuridique.fsh (entité juridique CPage complète), lettres budgétaires, paramètres applicatifs
    │   └── aliases.fsh                     # alias FHIR/HL7 + alias legacy vers l'IG commun
    └── pages/                              # Pages narratives publiées
        ├── index.md               # Accueil : architecture, catalogue des profils, mapping
        └── downloads.md           # Téléchargements (package, définitions, exemples)
```

## Profils et tables Oracle source

| Profil CPage | Parent (`ig-md-fhir-common`) | Table Oracle | Vérification du mapping |
|---|---|---|---|
| `CPageEntiteJuridiqueProfile` | `EntiteJuridiqueProfile` | `STR.CHO` | Commentaires FSH uniquement (pas de DDL indépendant) |
| `CPageEntiteGeographiqueProfile` | `EntiteGeographiqueProfile` | `STR.ETA` | Commentaires FSH uniquement (pas de DDL indépendant) |
| `CPageUFProfile` | `UFProfile` | `STR.UFO` | Commentaires FSH uniquement (pas de DDL indépendant) |
| `CPageSecteurBudgetaireProfile` | `SecteurBudgetaireProfile` | `SSBU` | Modèle Master Data uniquement (aucun DDL ni export de SSBU) |

Détail complet colonne par colonne, y compris les points de vigilance identifiés
(annotations FSH imprécises, colonnes non câblées, chevauchements avec l'IG
commun) : voir [`LEGACY_SUPPORT.md`](LEGACY_SUPPORT.md).

## Configuration SUSHI (`sushi-config.yaml`)

- `id: ig.mdm.fhir.cpage`, canonical `https://www.cpage.fr/ig/masterdata/cpage`.
- `dependencies: ig.mdm.fhir.common: dev`.
- `pages:` déclare uniquement `index.md` et `downloads.md` — même convention que
  `ig-md-fhir-common`, qui ne publie pas non plus de page détaillée par profil : le
  détail colonne par colonne est porté par `LEGACY_SUPPORT.md`, hors des pages
  publiées par l'IG Publisher.
- `menu:` expose Accueil, un lien externe vers l'IG Socle Commun, les Ressources de
  conformité (`artifacts.html`, générées automatiquement par SUSHI/IG Publisher) et
  les Téléchargements.

## Répertoires générés (non versionnés, non modifiés par la documentation)

`input-cache/`, `output/`, `temp/`, `fsh-generated/` sont produits par la chaîne de
build SUSHI/IG Publisher et ne font pas partie du contenu source.
