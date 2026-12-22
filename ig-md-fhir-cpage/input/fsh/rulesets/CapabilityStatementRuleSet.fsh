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
