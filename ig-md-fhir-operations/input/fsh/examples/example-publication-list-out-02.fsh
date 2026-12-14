Instance: publication-list-out-02
InstanceOf: Parameters
Usage: #example
Title: "Exemple de sortie de l'operation $publication-list en mode module"
Description: "Exemple de reponse de l'operation $publication-list a un module : deux tranches de lot lui sont ouvertes, a appliquer dans l'ordre recu."
* parameter[+].name = "batchTranche"
* parameter[=].part[+].name = "batchId"
* parameter[=].part[=].valueString = "PB-2026-000140"
* parameter[=].part[+].name = "tranche"
* parameter[=].part[=].valueInteger = 1
* parameter[+].name = "batchTranche"
* parameter[=].part[+].name = "batchId"
* parameter[=].part[=].valueString = "PB-2026-000142"
* parameter[=].part[+].name = "tranche"
* parameter[=].part[=].valueInteger = 0
