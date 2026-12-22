// =============================================
// Extension Pays de naissance (personne physique)
// =============================================

Extension: TiersBirthCountry
Id: tiers-birth-country
Title: "Pays de naissance"
Description: "Code INSEE du pays de naissance d'un tiers personne physique né à l'étranger (ETIER.CPNATI de la GEF) : les 3 derniers chiffres du code 99xxx, jamais 100 (France)."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only string
* valueString 1..1
* obeys tiers-birth-country-code
