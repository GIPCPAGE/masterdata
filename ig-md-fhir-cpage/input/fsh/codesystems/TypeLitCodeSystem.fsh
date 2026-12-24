// =============================================
// CodeSystem Type de lit — CPage
// Source : énumération du module patient CPage (colonne PAT.LLI.CARALL, domaine DV_CARALL).
// Liste propre à CPage, sans équivalent national : définie dans cet IG seul (décision PB-Q03 du type de lit),
// volontairement absente de l'IG common. Publiée par master-data-api (nomenclature TYPE_LIT, mapping Zone C
// TYPE_LIT_TO_FHIR_CODESYSTEM) sous cette identité.
// =============================================

CodeSystem: TypeLitCS
Id: type-lit-cs
Title: "Type de lit"
Description: "Types de lit : nature d'un lit d'hospitalisation (lettre unique), énumération du module patient CPage, avec leurs périodes de validité. Un code n'apparaît qu'une fois : la ressource publie sa période la plus récente, ouverte ou fermée (un type fermé porte status deprecated et dateFin). Les dates de validité sont des dates seules, sans heure ni fuseau. La ressource se lit par le code de la nomenclature, TYPE_LIT, et non par son id."
* ^version = "1.0.0"
* ^status = #active
* ^experimental = false
* ^date = "2026-12-15"
* ^language = #fr-FR
* ^caseSensitive = true
* ^content = #complete
* ^count = 9
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"

// Propriétés de concept : mêmes définitions que les autres nomenclatures à périodes publiées par master-data-api.
* ^property[+].code = #dateValid
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateValid"
* ^property[=].description = "Date de validité d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #dateMaj
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateMaj"
* ^property[=].description = "Date de mise à jour d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #dateFin
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateFin"
* ^property[=].description = "Date de fin d'exploitation d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #deprecationDate
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#deprecationDate"
* ^property[=].description = "Date Concept was deprecated"
* ^property[=].type = #dateTime
* ^property[+].code = #status
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[=].description = "A property that indicates the status of the concept."
* ^property[=].type = #code
* ^property[+].code = #retirementDate
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#retirementDate"
* ^property[=].description = "Date Concept was retired"
* ^property[=].type = #dateTime

// Libellé long en display, libellé court en désignation fr-FR. Les 9 types livrés sont ouverts depuis le 1900-01-01.
* #A "Autre"
* #A ^designation[+].language = #fr-FR
* #A ^designation[=].use = http://snomed.info/sct#900000000000013009
* #A ^designation[=].value = "Autre"
* #A ^property[+].code = #dateValid
* #A ^property[=].valueDateTime = "1900-01-01"
* #A ^property[+].code = #status
* #A ^property[=].valueCode = #active
* #B "Berceau"
* #B ^designation[+].language = #fr-FR
* #B ^designation[=].use = http://snomed.info/sct#900000000000013009
* #B ^designation[=].value = "Berceau"
* #B ^property[+].code = #dateValid
* #B ^property[=].valueDateTime = "1900-01-01"
* #B ^property[+].code = #status
* #B ^property[=].valueCode = #active
* #C "Lit de séance"
* #C ^designation[+].language = #fr-FR
* #C ^designation[=].use = http://snomed.info/sct#900000000000013009
* #C ^designation[=].value = "Lit de séance"
* #C ^property[+].code = #dateValid
* #C ^property[=].valueDateTime = "1900-01-01"
* #C ^property[+].code = #status
* #C ^property[=].valueCode = #active
* #H "Lit pour personne à mobilité réduite"
* #H ^designation[+].language = #fr-FR
* #H ^designation[=].use = http://snomed.info/sct#900000000000013009
* #H ^designation[=].value = "Lit mobilité réduite"
* #H ^property[+].code = #dateValid
* #H ^property[=].valueDateTime = "1900-01-01"
* #H ^property[+].code = #status
* #H ^property[=].valueCode = #active
* #I "Isolement"
* #I ^designation[+].language = #fr-FR
* #I ^designation[=].use = http://snomed.info/sct#900000000000013009
* #I ^designation[=].value = "Isolement"
* #I ^property[+].code = #dateValid
* #I ^property[=].valueDateTime = "1900-01-01"
* #I ^property[+].code = #status
* #I ^property[=].valueCode = #active
* #P "Privé"
* #P ^designation[+].language = #fr-FR
* #P ^designation[=].use = http://snomed.info/sct#900000000000013009
* #P ^designation[=].value = "Privé"
* #P ^property[+].code = #dateValid
* #P ^property[=].valueDateTime = "1900-01-01"
* #P ^property[+].code = #status
* #P ^property[=].valueCode = #active
* #R "Chaise roulante"
* #R ^designation[+].language = #fr-FR
* #R ^designation[=].use = http://snomed.info/sct#900000000000013009
* #R ^designation[=].value = "Chaise roulante"
* #R ^property[+].code = #dateValid
* #R ^property[=].valueDateTime = "1900-01-01"
* #R ^property[+].code = #status
* #R ^property[=].valueCode = #active
* #S "Supplémentaire"
* #S ^designation[+].language = #fr-FR
* #S ^designation[=].use = http://snomed.info/sct#900000000000013009
* #S ^designation[=].value = "Supplémentaire"
* #S ^property[+].code = #dateValid
* #S ^property[=].valueDateTime = "1900-01-01"
* #S ^property[+].code = #status
* #S ^property[=].valueCode = #active
* #U "Lit d'urgence (brancard)"
* #U ^designation[+].language = #fr-FR
* #U ^designation[=].use = http://snomed.info/sct#900000000000013009
* #U ^designation[=].value = "Lit d'urgence"
* #U ^property[+].code = #dateValid
* #U ^property[=].valueDateTime = "1900-01-01"
* #U ^property[+].code = #status
* #U ^property[=].valueCode = #active
