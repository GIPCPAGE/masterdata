// ============================================================================
// CapabilityStatement d'exigences (kind = requirements) de l'IG CPage
//
// Base /fhir/cpage/v{n}, n = MAJOR de l'IG CPage. Reprend les exigences de la
// base common (imports) et ajoute les profils propres aux modules CPage. Le
// CapabilityStatement de la base de l'API (GET [base]/metadata) le cite par
// instantiates = canonique|version de l'IG.
// ============================================================================

Instance: mdm-cpage-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Base FHIR de l'IG CPage — exigences"
Description: "Exigences d'une base FHIR conforme à l'IG CPage (/fhir/cpage/v{n}, n = version majeure de l'IG) : celles de la base de l'IG common, et en plus les profils CPage de la structure hospitalière et les paramètres applicatifs."
* id = "mdm-cpage-server"
* url = "https://www.cpage.fr/ig/masterdata/cpage/CapabilityStatement/mdm-cpage-server"
* name = "MdmCPageServer"
* status = #active
* experimental = false
* date = "2026-12-22"
* publisher = "CPage"
* contact[+].name = "CPage"
* contact[=].telecom[+].system = #email
* contact[=].telecom[=].value = "contact@cpage.fr"
* kind = #requirements
* imports[+] = "https://www.cpage.fr/ig/masterdata/common/CapabilityStatement/mdm-common-server"
* implementationGuide[+] = "https://www.cpage.fr/ig/masterdata/cpage/ImplementationGuide/ig.mdm.fhir.cpage"
* implementationGuide[+] = "https://www.cpage.fr/ig/masterdata/common/ImplementationGuide/ig.mdm.fhir.common"
* fhirVersion = #4.0.1
* format[+] = #json

* rest[+].mode = #server
* rest[=].documentation = "Base /fhir/cpage/v{n}, où n est la version majeure de l'IG CPage. Elle sert tout ce qu'exige la base de l'IG common (mdm-common-server) et, sous les mêmes types, les profils CPage ci-dessous. Une ressource émise ou reçue déclare son profil avec la version de l'IG (meta.profile = canonique|version)."
* rest[=].security.cors = true
* rest[=].security.service[+].coding[+].system = "http://terminology.hl7.org/CodeSystem/restful-security-service"
* rest[=].security.service[=].coding[=].code = #OAuth
* rest[=].security.service[=].coding[=].display = "OAuth"
* rest[=].security.description = "Jeton Bearer OAuth2 (OpenID Connect) obligatoire sur toute requête, metadata comprise."

// --- Organization : profils CPage de la structure hospitalière ---
* rest[=].resource[+].type = #Organization
* rest[=].resource[=].documentation = "Entités de la structure hospitalière avec les attributs propres aux modules CPage."
* rest[=].resource[=].supportedProfile[+] = Canonical(CPageEntiteJuridiqueProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(CPageEntiteGeographiqueProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(CPageUFProfile)
* rest[=].resource[=].supportedProfile[+] = Canonical(CPageSecteurBudgetaireProfile)
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)
* insert InteractionAttendue(history-instance, SHOULD)
* insert InteractionAttendue(history-type, SHOULD)

// --- Parameters : paramètres applicatifs ---
* rest[=].resource[+].type = #Parameters
* rest[=].resource[=].documentation = "Paramètres applicatifs CPage, globaux, par tenant ou par période."
* rest[=].resource[=].supportedProfile[+] = Canonical(CPageParametresApplicatifProfile)
* insert InteractionAttendue(read, SHALL)
* insert InteractionAttendue(search-type, SHALL)
