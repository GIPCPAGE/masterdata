// =============================================
// Exemple: Tiers personne physique née à l'étranger
// =============================================
Instance: ExempleTiersPersonnePhysiqueNeeEtranger
InstanceOf: TiersProfile
Usage: #example
Title: "Tiers personne physique née à l'étranger (débiteur)"
Description: "Exemple d'une personne physique née à l'étranger : lieu de naissance E et pays de naissance, sans commune. Catégorie de tiers 01 (personne physique)."

* identifier[etierId].value = "TIERS345679"
* identifier[nir].value = "175049910912370"
* active = true

* name = "Dupont"
* extension[usePeriod].valuePeriod.start = "2020-01-01"
* extension[tgCategory].valueCodeableConcept = https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-category-cs#01 "Personne physique"
* extension[legalNature].valueCodeableConcept = https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-legal-nature-cs#01 "Particulier"

// Personne physique : civilité, prénom, nom, naissance à l'étranger (lieu E, pays : Allemagne, INSEE 99109)
* contact[personnePhysique].name.prefix = "M"
* contact[personnePhysique].name.given = "Jean"
* contact[personnePhysique].name.family = "Dupont"
* contact[personnePhysique].extension[birthDate].valueDate = "1975-04-12"
* contact[personnePhysique].extension[birthName].valueString = "Müller"
* contact[personnePhysique].extension[birthPlace].valueString = "E"
* contact[personnePhysique].extension[birthCountry].valueCoding = https://www.cpage.fr/ig/masterdata/common/CodeSystem/pays-cs#DE "Allemagne"

* address.line[0] = "15 Rue de la République"
* address.city = "Lyon"
* address.postalCode = "69002"
* address.country = "FR"
* telecom[0].system = #phone
* telecom[0].value = "+33478000000"
* telecom[0].use = #work
* telecom[1].system = #email
* telecom[1].value = "jean.dupont@example.fr"
* telecom[1].use = #work

* extension[bankAccount][0].extension[titulaire].valueString = "Jean Dupont"
* extension[bankAccount][0].extension[iban].valueString = "FR7630002005501234567890123"
* extension[bankAccount][0].extension[bic].valueString = "CRLYFRPPXXX"
* extension[bankAccount][0].extension[actif].valueBoolean = true
