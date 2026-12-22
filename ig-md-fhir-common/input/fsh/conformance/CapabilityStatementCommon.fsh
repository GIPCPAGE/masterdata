// ============================================================================
// CapabilityStatement d'exigences (kind = requirements) de l'IG common
//
// Ce qu'une base FHIR conforme à l'IG common sert. Le CapabilityStatement de
// chaque base de l'API (GET [base]/metadata, kind = instance) les cite par
// instantiates = canonique|version de l'IG.
//
//   mdm-common-server             base /fhir/common/v{n}, n = MAJOR de l'IG
//   mdm-common-terminologie-server  base /fhir/common (CodeSystem, ValueSet)
//
// La version exposée d'une ressource est celle de l'IG qui publie son profil
// (meta.profile = canonique|version), jamais une version interne de Master Data.
// ============================================================================

Instance: mdm-common-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Base FHIR de l'IG common — exigences"
Description: "Exigences d'une base FHIR conforme à l'IG common (/fhir/common/v{n}, n = version majeure de l'IG) : lecture et recherche des tiers, de la structure hospitalière et des communes, sous la forme standard [base]/[type]. Le profil précis d'une ressource est donné par meta.profile, avec la version de l'IG."
* id = "mdm-common-server"
* url = "https://www.cpage.fr/ig/masterdata/common/CapabilityStatement/mdm-common-server"
* name = "MdmCommonServer"
* status = #active
* experimental = false
* date = "2026-12-22"
* publisher = "CPage"
* contact[+].name = "CPage"
* contact[=].telecom[+].system = #email
* contact[=].telecom[=].value = "contact@cpage.fr"
* kind = #requirements
* implementationGuide = "https://www.cpage.fr/ig/masterdata/common/ImplementationGuide/ig.mdm.fhir.common"
* fhirVersion = #4.0.1
* format[+] = #json

* rest[+].mode = #server
* rest[=].documentation = "Base /fhir/common/v{n}, où n est la version majeure de l'IG common : elle sert chaque ressource dans la version de son profil publiée par cette version de l'IG. Une ressource émise ou reçue déclare son profil avec la version de l'IG (meta.profile = canonique|version). Tous les profils d'un même type FHIR sont servis sous [base]/[type] : une Organization peut être un tiers ou une entité de la structure hospitalière, une Location une commune ou un site, selon son meta.profile."
* rest[=].security.cors = true
* rest[=].security.service[+].coding[+].system = "http://terminology.hl7.org/CodeSystem/restful-security-service"
* rest[=].security.service[=].coding[=].code = #OAuth
* rest[=].security.service[=].coding[=].display = "OAuth"
* rest[=].security.description = "Jeton Bearer OAuth2 (OpenID Connect) obligatoire sur toute requête, metadata comprise."

// --- Organization : tiers et structure hospitalière ---
* rest[=].resource[+].type = #Organization
* rest[=].resource[=].documentation = "Tiers (et leurs établissements secondaires) et entités de la structure hospitalière. Historique : GET [base]/Organization/_history?_since=… pour une synchronisation par différence."
* rest[=].resource[=].supportedProfile[+] = Canonical(TiersProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(TiersEtablissementSecondaireProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(StructureHospitaliereOrganizationProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(GHTProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(EntiteJuridiqueProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(EntiteGeographiqueProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(GroupementHospitalierProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(DirectionTransversaleProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(PoleProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(DepartementProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(ServiceProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(SecteurProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(CentreResponsabiliteProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(CentreActiviteProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(UFProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(UniteMedicaleProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(PacUacProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(UniteGestionProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(SecteurBudgetaireProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(SectionAnalyseProfile)
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)
* insert InteractionAttendue(history-instance, SHOULD)
* insert InteractionAttendue(history-type, SHOULD)
* insert RechercheCommonAttendue(tiers-category, tiers-category-search-parameter, token, SHOULD)
* insert RechercheCommonAttendue(tiers-legal-nature, tiers-legal-nature-search-parameter, token, SHOULD)
* insert RechercheCommonAttendue(bank-account-iban, bank-account-iban, string, SHOULD)
* insert OperationCommonAttendue(hierarchy, strh-hierarchy-operation, SHOULD)

// --- Location : communes et sites de la structure hospitalière ---
* rest[=].resource[+].type = #Location
* rest[=].resource[=].documentation = "Communes françaises (COG INSEE) et sites de la structure hospitalière (bâtiment, chambre, lit, salle d'examen)."
* rest[=].resource[=].supportedProfile[+] = Canonical(CommuneFrancaiseProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(StructureHospitaliereSiteProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(BatimentProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(ChambreProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(LitProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(SalleExamenProfile)
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)
* insert InteractionAttendue(history-instance, SHOULD)


Instance: mdm-common-terminologie-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Terminologie de l'IG common — exigences"
Description: "Exigences de la base de terminologie de l'IG common (/fhir/common) : CodeSystem et ValueSet définis par CPage et gérés par Master Data, servis sans version majeure."
* id = "mdm-common-terminologie-server"
* url = "https://www.cpage.fr/ig/masterdata/common/CapabilityStatement/mdm-common-terminologie-server"
* name = "MdmCommonTerminologieServer"
* status = #active
* experimental = false
* date = "2026-12-22"
* publisher = "CPage"
* contact[+].name = "CPage"
* contact[=].telecom[+].system = #email
* contact[=].telecom[=].value = "contact@cpage.fr"
* kind = #requirements
* implementationGuide = "https://www.cpage.fr/ig/masterdata/common/ImplementationGuide/ig.mdm.fhir.common"
* fhirVersion = #4.0.1
* format[+] = #json

* rest[+].mode = #server
* rest[=].documentation = "Base /fhir/common : listes de codes de l'IG common, sans version majeure dans l'adresse."
* rest[=].security.cors = true
* rest[=].security.service[+].coding[+].system = "http://terminology.hl7.org/CodeSystem/restful-security-service"
* rest[=].security.service[=].coding[=].code = #OAuth
* rest[=].security.service[=].coding[=].display = "OAuth"
* rest[=].security.description = "Jeton Bearer OAuth2 (OpenID Connect) obligatoire sur toute requête, metadata comprise."

* rest[=].resource[+].type = #CodeSystem
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)

* rest[=].resource[+].type = #ValueSet
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)
* rest[=].resource[=].operation[+].name = "expand"
* rest[=].resource[=].operation[=].definition = "http://hl7.org/fhir/OperationDefinition/ValueSet-expand"
* rest[=].resource[=].operation[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest[=].resource[=].operation[=].extension[=].valueCode = #SHOULD
