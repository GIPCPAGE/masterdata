// =============================================
// Extension Nom de naissance (personne physique)
// =============================================

Extension: TiersBirthName
Id: tiers-birth-name
Title: "Nom de naissance"
Description: "Nom de naissance d'un tiers personne physique (ETIER.NMNATI de la GEF), 38 caractères au plus. Facultatif : son caractère obligatoire est paramétrable par site dans la GEF."
* ^status = #active
* ^context[0].type = #element
* ^context[0].expression = "Organization.contact"
* value[x] only string
* valueString 1..1
* valueString ^maxLength = 38
