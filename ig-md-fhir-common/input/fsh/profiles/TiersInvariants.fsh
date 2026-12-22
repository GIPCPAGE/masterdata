// =============================================
// Invariants du modèle Tiers
// =============================================

Invariant: tiers-siret-siren
Description: "Les 9 premiers chiffres du SIRET de l'établissement principal sont le SIREN du tiers."
Severity: #error
Expression: "identifier.where(system = 'https://sirene.fr').exists() and identifier.where(system = 'https://sirene.fr/siren').exists() implies identifier.where(system = 'https://sirene.fr').value.first().substring(0, 9) = identifier.where(system = 'https://sirene.fr/siren').value.first()"

Invariant: tiers-contact-adresse
Description: "Un contact sans purpose est une adresse d'ordre supérieur à 1 : il porte une adresse."
Severity: #error
Expression: "purpose.exists() or address.exists()"

Invariant: tiers-birth-place-code
Description: "Le lieu de naissance vaut F (France) ou E (étranger)."
Severity: #error
Expression: "value.ofType(string).matches('^[FE]$')"

Invariant: tiers-birth-commune-code
Description: "Le code INSEE de la commune de naissance compte 5 caractères : 2 chiffres (2A ou 2B pour la Corse), puis 3 chiffres."
Severity: #error
Expression: "value.ofType(string).matches('^([0-9]{2}|2A|2B)[0-9]{3}$')"

Invariant: tiers-birth-country-code
Description: "Le code INSEE du pays de naissance compte 3 chiffres (les 3 derniers du code 99xxx)."
Severity: #error
Expression: "value.ofType(string).matches('^[0-9]{3}$')"

Invariant: tiers-birth-country-hors-france
Description: "Une personne née à l'étranger (lieu de naissance E) n'a pas la France (100) pour pays de naissance."
Severity: #error
Expression: "extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-place').value.ofType(string) = 'E' implies extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-country').value.ofType(string) != '100'"

Invariant: tiers-birth-lieu-coherent
Description: "Les codes suivent le lieu de naissance : une commune suppose le lieu F (France), un pays autre que la France (100) le lieu E (étranger)."
Severity: #error
Expression: "(extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-commune').exists() implies extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-place').value.ofType(string) = 'F') and (extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-country').exists() implies (extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-place').value.ofType(string) = 'E' or (extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-place').value.ofType(string) = 'F' and extension('https://www.cpage.fr/ig/masterdata/common/StructureDefinition/tiers-birth-country').value.ofType(string) = '100')))"
