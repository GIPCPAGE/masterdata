Instance: mdm-publication-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Base des operations MDM — exigences"
Description: "Exigences d'une base FHIR conforme a l'IG des operations (/fhir) : operations systeme de publication Master Data $publication-metadata, $publication-bundle et $publication-list. L'acces est securise par Bearer token OAuth2. $publication-bundle repond en mode synchrone ou asynchrone (Prefer: respond-async). Le CapabilityStatement de la base de l'API (GET /fhir/metadata) le cite par instantiates."
* id = "mdm-publication-server"
* url = "https://www.cpage.fr/ig/masterdata/operations/CapabilityStatement/mdm-publication-server"
* name = "MdmPublicationServer"
* status = #active
* experimental = false
* date = "2026-12-22"
* publisher = "CPage"
* contact[+].name = "CPage"
* contact[=].telecom[+].system = #email
* contact[=].telecom[=].value = "contact@cpage.fr"
* kind = #requirements
* implementationGuide = "https://www.cpage.fr/ig/masterdata/operations/ImplementationGuide/ig.mdm.fhir.operations"
* fhirVersion = #4.0.1
* format[+] = #json

* rest[+].mode = #server
* rest[=].documentation = "Base FHIR des operations systeme de publication MDM. Les operations sont accessibles en HTTP POST sur l'endpoint systeme /fhir/$operation. L'authentification est requise via un Bearer token OAuth2 pour toutes les operations."
* rest[=].security.cors = true
* rest[=].security.service[+].coding[+].system = "http://terminology.hl7.org/CodeSystem/restful-security-service"
* rest[=].security.service[=].coding[=].code = #OAuth
* rest[=].security.service[=].coding[=].display = "OAuth"
* rest[=].security.description = "Authentification par Bearer token (OAuth2 / OpenID Connect). Le serveur exige un jeton valide pour toutes les operations de consultation. Le champ targetTenant peut etre controle en fonction des droits du jeton."
* rest[=].operation[+].name = "publication-metadata"
* rest[=].operation[=].definition = Canonical(publication-metadata)
* rest[=].operation[=].documentation = "Recupere les metadonnees d'un lot publie : scope (GLOBAL/CLIENT), tenant cible, type de bundle, liste des types de ressources, statut (READY/PROCESSING/FAILED) et identifiant de la transaction source."
* rest[=].operation[+].name = "publication-bundle"
* rest[=].operation[=].definition = Canonical(publication-bundle)
* rest[=].operation[=].documentation = "Recupere le contenu publie d'un lot sous forme de Bundle FHIR (transaction ou batch). Supporte le mode asynchrone : si l'en-tete Prefer: respond-async est present, retourne 202 Accepted + Content-Location pour polling."
* rest[=].operation[+].name = "publication-list"
* rest[=].operation[=].definition = Canonical(publication-list)
* rest[=].operation[=].documentation = "Retourne la liste des identifiants de lots publies (format PB-{id}) compris dans un intervalle donne. Permet le rattrapage (gap detection) : un consommateur peut detecter les lots manques en fournissant son dernier lot connu via fromExclusiveBatchId."
