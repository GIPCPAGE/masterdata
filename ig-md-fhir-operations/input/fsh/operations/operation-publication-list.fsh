Instance: publication-list
InstanceOf: OperationDefinition
Usage: #definition
Title: "Operation de listage des lots publies dans un intervalle"
Description: "Retourne la liste des identifiants de lots publies compris dans un intervalle donne. Utilise pour le rattrapage (gap detection) : permet a un consommateur de detecter les lots qu'il aurait manques. Appelee par un module d'un etablissement (codeModule et tenantNumeroFiness), elle retourne a la place les tranches de lot ouvertes a ce module apres son curseur, dans l'ordre ou il doit les appliquer."
* id = "publication-list"
* url = "https://www.cpage.fr/ig/masterdata/operations/OperationDefinition/publication-list"
* name = "PublicationList"
* status = #active
* kind = #operation
* code = #publication-list
* system = true
* type = false
* instance = false
* affectsState = false

* parameter[+].name = #fromExclusiveBatchId
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #string
* parameter[=].documentation = "Identifiant de lot borne basse exclusive (format PB-{id}). Les lots dont l'identifiant est strictement superieur a cette valeur seront retournes."

* parameter[+].name = #toInclusiveBatchId
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #string
* parameter[=].documentation = "Identifiant de lot borne haute inclusive (format PB-{id}). Si absent, tous les lots au-dela de fromExclusiveBatchId sont retournes."

* parameter[+].name = #fromExclusiveTranche
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #integer
* parameter[=].documentation = "Avec codeModule : numero de la derniere tranche du lot fromExclusiveBatchId appliquee par le module. Si absent, ce lot est tenu pour entierement applique."

* parameter[+].name = #tenantNumeroFiness
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #string
* parameter[=].documentation = "Numero FINESS de l'etablissement du module appelant. Obligatoire avec codeModule."

* parameter[+].name = #codeModule
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #string
* parameter[=].documentation = "Code du module appelant. Si present, la reponse porte les tranches de lot ouvertes a ce module (batchTranche) au lieu des identifiants de lot (batchId)."

* parameter[+].name = #batchId
* parameter[=].use = #out
* parameter[=].min = 0
* parameter[=].max = "*"
* parameter[=].type = #string
* parameter[=].documentation = "Sans codeModule : identifiant d'un lot publie compris dans l'intervalle (format PB-{id}). Les resultats sont tries par identifiant ascendant. Un parametre de ce nom est emis par lot trouve."

* parameter[+].name = #batchTranche
* parameter[=].use = #out
* parameter[=].min = 0
* parameter[=].max = "*"
* parameter[=].documentation = "Avec codeModule : une tranche de lot ouverte au module, dans l'ordre d'application (lot, puis tranche). La liste s'arrete a la premiere tranche qui attend l'application d'un autre module."
* parameter[=].part[+].name = #batchId
* parameter[=].part[=].use = #out
* parameter[=].part[=].min = 1
* parameter[=].part[=].max = "1"
* parameter[=].part[=].type = #string
* parameter[=].part[=].documentation = "Identifiant du lot (format PB-{id})."
* parameter[=].part[+].name = #tranche
* parameter[=].part[=].use = #out
* parameter[=].part[=].min = 1
* parameter[=].part[=].max = "1"
* parameter[=].part[=].type = #integer
* parameter[=].part[=].documentation = "Numero de la tranche dans le lot, a partir de 0."
