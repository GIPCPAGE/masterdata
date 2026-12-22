// =============================================
// RuleSets des CapabilityStatement d'exigences (kind = requirements)
// Chaque interaction, recherche ou opération porte son niveau d'attente
// (SHALL, SHOULD, MAY) par l'extension standard capabilitystatement-expectation.
// À insérer après la déclaration de la ressource (rest[=].resource[=]).
// Les paramètres ne portent que des identifiants, jamais d'URL.
// =============================================

RuleSet: InteractionAttendue(code, attente)
* rest[=].resource[=].interaction[+].code = #{code}
* rest[=].resource[=].interaction[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest[=].resource[=].interaction[=].extension[=].valueCode = #{attente}

// Paramètre de recherche défini par l'IG common (SearchParameter/{id}).
RuleSet: RechercheCommonAttendue(nom, id, type, attente)
* rest[=].resource[=].searchParam[+].name = "{nom}"
* rest[=].resource[=].searchParam[=].definition = "https://www.cpage.fr/ig/masterdata/common/SearchParameter/{id}"
* rest[=].resource[=].searchParam[=].type = #{type}
* rest[=].resource[=].searchParam[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest[=].resource[=].searchParam[=].extension[=].valueCode = #{attente}

// Opération définie par l'IG common (OperationDefinition/{id}).
RuleSet: OperationCommonAttendue(nom, id, attente)
* rest[=].resource[=].operation[+].name = "{nom}"
* rest[=].resource[=].operation[=].definition = "https://www.cpage.fr/ig/masterdata/common/OperationDefinition/{id}"
* rest[=].resource[=].operation[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest[=].resource[=].operation[=].extension[=].valueCode = #{attente}
