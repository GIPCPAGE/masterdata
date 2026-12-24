// =============================================
// Extension Pays de naissance (personne physique)
// =============================================

Extension: TiersBirthCountry
Id: tiers-birth-country
Title: "Pays de naissance"
Description: "Pays de naissance d'un tiers personne physique né à l'étranger (ETIER.CPNATI de la GEF), codé dans le référentiel pivot des pays (pays-cs, code ISO 3166-1 alpha-2). Le code INSEE 99xxx de la GEF s'y convertit par la propriété codeInseePays. Jamais la France (FR)."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only Coding
* valueCoding 1..1
* valueCoding from PaysVS (extensible)
* valueCoding.system 1..1
* valueCoding.code 1..1
* valueCoding ^short = "Pays de naissance (pays-cs, code ISO 3166-1 alpha-2)"
