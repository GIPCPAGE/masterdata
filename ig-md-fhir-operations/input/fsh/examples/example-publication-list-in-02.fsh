Instance: publication-list-in-02
InstanceOf: Parameters
Usage: #example
Title: "Exemple d'entree de l'operation $publication-list en mode module"
Description: "Exemple d'appel de l'operation $publication-list par un module d'un etablissement : curseur du module (dernier lot applique et derniere tranche appliquee de ce lot), numero FINESS de l'etablissement et code du module."
* parameter[+].name = "fromExclusiveBatchId"
* parameter[=].valueString = "PB-2026-000140"
* parameter[+].name = "fromExclusiveTranche"
* parameter[=].valueInteger = 0
* parameter[+].name = "tenantNumeroFiness"
* parameter[=].valueString = "123456789"
* parameter[+].name = "codeModule"
* parameter[=].valueString = "gef"
