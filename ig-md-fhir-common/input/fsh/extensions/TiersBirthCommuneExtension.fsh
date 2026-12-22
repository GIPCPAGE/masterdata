// =============================================
// Extension Commune de naissance (personne physique)
// =============================================

Extension: TiersBirthCommune
Id: tiers-birth-commune
Title: "Commune de naissance"
Description: "Code INSEE de la commune de naissance d'un tiers personne physique né en France (ETIER.COMNTI de la GEF) : 5 caractères, 2A ou 2B en tête pour la Corse. Code tel que la GEF le porte, la commune pouvant avoir disparu depuis."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only string
* valueString 1..1
* obeys tiers-birth-commune-code
