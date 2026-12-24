// =============================================
// Extension Commune de naissance (personne physique)
// =============================================

Extension: TiersBirthCommune
Id: tiers-birth-commune
Title: "Commune de naissance"
Description: "Commune de naissance d'un tiers personne physique né en France (ETIER.COMNTI de la GEF), codée dans le Code Officiel Géographique historisé (communes-fr-cs) : code INSEE de 5 caractères, 2A ou 2B en tête pour la Corse. Code tel que la GEF le porte : la commune peut avoir disparu depuis, d'où la liaison extensible au ValueSet des communes actives."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only Coding
* valueCoding 1..1
* valueCoding from CommunesFrancaisesActivesValueSet (extensible)
* valueCoding.system 1..1
* valueCoding.code 1..1
* valueCoding ^short = "Commune de naissance (communes-fr-cs, code INSEE)"
* obeys tiers-birth-commune-code
