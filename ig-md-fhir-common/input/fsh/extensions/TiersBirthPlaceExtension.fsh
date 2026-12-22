// =============================================
// Extension Lieu de naissance (personne physique)
// =============================================

Extension: TiersBirthPlace
Id: tiers-birth-place
Title: "Lieu de naissance"
Description: "Lieu de naissance d'un tiers personne physique, comme ETIER.LINATI de la GEF : F (France), précisé par la commune de naissance (tiers-birth-commune), ou E (étranger), précisé par le pays de naissance (tiers-birth-country)."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only string
* valueString 1..1
* obeys tiers-birth-place-code
