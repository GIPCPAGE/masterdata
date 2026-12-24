# Soumission d'un lot par une application tierce

Cette page décrit l'opération [`$ingest-externe`](OperationDefinition-ingest-externe.html), par laquelle une
application tierce (SEMAPHORE, OKAVEO, MARCO WEB…) soumet ses données à Master Data.

## Adresse

L'opération est servie sur la base FHIR de l'IG contre lequel l'éditeur écrit, comme les lectures et
`$publication-bundle` :

```http
POST /fhir/cpage/v1/$ingest-externe
POST /fhir/common/v1/$ingest-externe
Content-Type: application/fhir+json
```

La version majeure de l'IG de la base fixe la version de chaque ressource : le paramètre `versionRessource`
devient facultatif ; s'il est donné, il doit valoir la version majeure de la base. Les entrées portent des profils
de l'IG de la base (`meta.profile`). L'opération est déclarée (`rest.operation`) dans le CapabilityStatement de
chaque base (`GET [base]/metadata`).

`POST /fhir/$ingest-externe` reste servi comme **alias déprécié**, au comportement inchangé, le temps que les
éditeurs migrent. Sa date de retrait reste à fixer.

## Pourquoi une opération, et non une interaction batch

L'opération soumet des données à un **rapprochement validé par un humain** : Master Data ouvre une transaction
soumise à validation, suivie de la détection des doublons, et n'écrit rien dans le référentiel avant cette
validation. Une interaction `batch` FHIR promettrait l'exécution immédiate de la requête REST de chaque entrée
(`entry.request`) et un `201 Created`, ce que Master Data ne fait pas, à dessein.

## Corps de la requête

Le Bundle est envoyé tel quel :

- type attendu : `collection` (« voici mes données ») ;
- `batch` est accepté, avec ou sans `entry.request`, qui n'est pas lu ;
- `transaction` est refusé.

## Réponse

| Élément | Contenu |
|---|---|
| Corps | Bundle `batch-response` : une entrée par entrée reçue, dans le même ordre ; `200` sans `Location` pour une entrée acceptée, `OperationOutcome` pour une entrée rejetée |
| `X-Transaction-Id` | Transaction Master Data ouverte pour le lot |
| `X-Ressources-Ingerees` | Nombre d'entrées acceptées |
| `X-Ressources-Rejetees` | Nombre d'entrées rejetées |
| `X-Ressources-Inchangees` | Nombre d'entrées identiques à ce que Master Data connaît déjà |
