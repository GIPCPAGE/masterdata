Instance: ingest-externe
InstanceOf: OperationDefinition
Usage: #definition
Title: "Operation de soumission d'un lot par une application tierce"
Description: "Soumet un lot de ressources d'une application tierce (SEMAPHORE, OKAVEO, MARCO WEB...) a un rapprochement valide par un humain : Master Data ouvre une transaction soumise a validation, puis a detection des doublons. Rien n'est ecrit dans le referentiel avant cette validation."
* id = "ingest-externe"
* url = "https://www.cpage.fr/ig/masterdata/operations/OperationDefinition/ingest-externe"
* name = "IngestExterne"
* status = #active
* kind = #operation
* code = #ingest-externe
* system = true
* type = false
* instance = false
* affectsState = true
* comment = """
Servie sur la base d'un IG : `POST /fhir/{ig}/v{n}/$ingest-externe`, pour les IG common et cpage et leurs versions
majeures servies. La version majeure de l'IG de la base fixe celle de chaque ressource ; les entrees portent des
profils de cet IG (`meta.profile`). `POST /fhir/$ingest-externe` reste servi comme alias deprecie, avec le parametre
`versionRessource` obligatoire pour une ressource dont les entrees ne portent pas `meta.profile|version`.

Le Bundle est envoye tel quel dans le corps de la requete. Type attendu : `collection` ; `batch` est accepte (avec ou
sans `entry.request`, qui n'est pas lu : Master Data decide lui-meme de creer, de versionner ou d'ignorer chaque
entree) ; `transaction` est refuse.

Reponse : Bundle `batch-response`, une entree par entree recue, dans le meme ordre, `200` sans `Location` pour une
entree acceptee, `OperationOutcome` pour une entree rejetee. Compte rendu en en-tetes : `X-Transaction-Id`,
`X-Ressources-Ingerees`, `X-Ressources-Rejetees`, `X-Ressources-Inchangees`.
"""

* parameter[+].name = #resource
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #Bundle
* parameter[=].documentation = "Lot soumis : Bundle `collection` (ou `batch`, accepte), une entree par ressource, chacune avec son `meta.profile` de l'IG de la base."

* parameter[+].name = #versionRessource
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "*"
* parameter[=].type = #string
* parameter[=].documentation = "Facultatif sous la base d'un IG : `CODE:MAJEURE` par ressource, qui doit valoir la version majeure de la base (400 sinon). Obligatoire sur l'alias deprecie pour une ressource sans `meta.profile|version`."

* parameter[+].name = #return
* parameter[=].use = #out
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #Bundle
* parameter[=].documentation = "Bundle `batch-response` : une entree par entree recue, `200` si acceptee, `OperationOutcome` si rejetee."
