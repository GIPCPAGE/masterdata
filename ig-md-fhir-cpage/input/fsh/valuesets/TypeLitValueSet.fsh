// =============================================
// ValueSet Type de lit — CPage
// Types de lit actifs. Défini dans l'IG CPage seul, comme son CodeSystem (décision PB-Q03 du type de lit).
// =============================================

ValueSet: TypeLitVS
Id: type-lit-vs
Title: "Type de lit ValueSet"
Description: "Types de lit actifs : nature d'un lit d'hospitalisation (lettre unique), énumération du module patient CPage. Un type fermé n'y figure plus : la ressource publiée par master-data-api énumère les seuls codes actifs, avec la version du CodeSystem, plutôt que d'inclure tout le système. Elle se lit par le code de la nomenclature, TYPE_LIT."
* ^version = "1.0.0"
* ^status = #active
* ^experimental = false
* ^language = #fr-FR
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* TypeLitCS#A "Autre"
* TypeLitCS#B "Berceau"
* TypeLitCS#C "Lit de séance"
* TypeLitCS#H "Lit pour personne à mobilité réduite"
* TypeLitCS#I "Isolement"
* TypeLitCS#P "Privé"
* TypeLitCS#R "Chaise roulante"
* TypeLitCS#S "Supplémentaire"
* TypeLitCS#U "Lit d'urgence (brancard)"
