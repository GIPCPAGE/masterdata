// =============================================
// Exemple : Entité Juridique CPage (STR.CHO)
// =============================================
// Instance complète conforme à CPageEntiteJuridiqueProfile : tous les éléments obligatoires (1..1), compte du receveur
// (IBAN, BIC, domiciliation), codes ASAP, code CEDEX de l'adresse, statut juridique codé.

Instance: ExempleCPageEntiteJuridiqueCHUDijon
InstanceOf: CPageEntiteJuridiqueProfile
Usage: #example
Title: "Exemple Entité Juridique CPage — CHU Dijon"
Description: "Entité juridique du CHU de Dijon avec les extensions CPage (receveur et compte bancaire, ASAP, statut juridique, CEDEX)."

* id = "cpage-entite-juridique-chu-dijon"
* meta.profile = "https://www.cpage.fr/ig/masterdata/cpage/StructureDefinition/cpage-entite-juridique-profile"
* active = true
* name = "CHU Dijon Bourgogne"
* alias[0] = "CHU Dijon"
* alias[1] = "CHU DIJON"

* identifier[strHId].system = "https://www.cpage.fr/ig/masterdata/common/identifiers/strh"
* identifier[strHId].value = "chu-dijon-ej-cpage-001"
* identifier[choCode].system = "https://www.cpage.fr/ig/masterdata/common/identifiers/cho-code"
* identifier[choCode].value = "CH"
* identifier[finess].system = "https://finess.esante.gouv.fr"
* identifier[finess].value = "210780581"
* identifier[finess].type.coding.system = "https://hl7.fr/ig/fhir/core/CodeSystem/fr-core-cs-v2-0203"
* identifier[finess].type.coding.code = #FINEJ
* identifier[finessHQ].system = "https://finess.esante.gouv.fr/siege"
* identifier[finessHQ].value = "210780581"
* identifier[siret].system = "https://sirene.fr"
* identifier[siret].value = "26210004300019"
* identifier[tva].system = "urn:oid:1.2.250.1.69.1.1011"
* identifier[tva].value = "FR12262100043"

* type[legalEntityType].coding.system = "https://hl7.fr/ig/fhir/core/CodeSystem/fr-core-cs-v2-3307"
* type[legalEntityType].coding.code = #LEGAL-ENTITY

* extension[usePeriod].valuePeriod.start = "2020-01-01"
* extension[shortName].valueString = "CHU Dijon"
* extension[sae].valueCodeableConcept.coding.system = "https://mos.esante.gouv.fr/NOS/TRE_R66-CategorieEtablissement/FHIR/TRE-R66-CategorieEtablissement"
* extension[sae].valueCodeableConcept.coding.code = #101
* extension[codeApe].valueString = "8610Z"
* extension[organismesPatronauxCommuns].extension[cnavts].valueString = "1234567890"
* extension[organismesPatronauxCommuns].extension[ircantec].valueString = "1234567890123"
* extension[organismesPatronauxCommuns].extension[urssaf].extension[numero].valueString = "210000000000001"
* extension[organismesPatronauxCommuns].extension[urssaf].extension[code].valueString = "2100"
* extension[organismesPatronauxCommuns].extension[urssaf].extension[libelle].valueString = "URSSAF DIJON"
* extension[organismesPatronaux].extension[accidentTravail].valueString = "2100001"
* extension[organismesPatronaux].extension[retraiteComplementaire].valueString = "210000"
* extension[organismesPatronaux].extension[camarca].valueString = "210000000000"
* extension[organismesPatronaux].extension[cnracl].valueString = "210000"

* extension[statutJuridique].valueCodeableConcept.coding.system = "https://mos.esante.gouv.fr/NOS/TRE_R72-FinessStatutJuridique/FHIR/TRE-R72-FinessStatutJuridique"
* extension[statutJuridique].valueCodeableConcept.coding.code = #16
* extension[codeCpcm].valueString = "1234567890123"
* extension[categoriePmsi].valueCode = #10
* extension[localisationDomTom].valueCode = #970
* extension[numerosEmetteur].extension[emetteurEH].valueString = "123456"
* extension[numerosEmetteur].extension[emetteurCommun].valueInteger = 1
* extension[horaires].valueString = "Lun-Ven 8h-18h"
* extension[numeroLot].valueString = "1"
* extension[codeCanton].valueString = "05"
* extension[codeRegion].valueString = "27"
* extension[comptabiliteM22].valueBoolean = true
* extension[indicateurArrondissement].valueBoolean = false
* extension[identifiantTpg].valueString = "021001"

* address.line[0] = "1 Boulevard Jeanne d'Arc"
* address.postalCode = "21079"
* address.city = "DIJON"
* address.country = "FR"
* address.extension[inseeCode].valueCoding.system = "https://mos.esante.gouv.fr/NOS/TRE_R13-CommuneOM/FHIR/TRE-R13-CommuneOM"
* address.extension[inseeCode].valueCoding.code = #21231
* address.extension[codeCedex].valueString = "21033"

* telecom[telephone].system = #phone
* telecom[telephone].value = "0380293030"

* extension[receveur].extension[raisonSociale].valueString = "TRESORERIE DU CHU DE DIJON"
* extension[receveur].extension[adresse].valueAddress.line[0] = "2 Rue de la Tresorerie"
* extension[receveur].extension[adresse].valueAddress.postalCode = "21000"
* extension[receveur].extension[adresse].valueAddress.city = "DIJON"
* extension[receveur].extension[adresse].valueAddress.country = "FR"
* extension[receveur].extension[adresse].valueAddress.extension[inseeCode].valueCoding.system = "https://mos.esante.gouv.fr/NOS/TRE_R13-CommuneOM/FHIR/TRE-R13-CommuneOM"
* extension[receveur].extension[adresse].valueAddress.extension[inseeCode].valueCoding.code = #21231
* extension[receveur].extension[compte].extension[iban].valueString = "FR7630001007941234567890185"
* extension[receveur].extension[compte].extension[bic].valueString = "BDFEFRPPCCT"
* extension[receveur].extension[compte].extension[domiciliation].valueString = "BDF DIJON"
* extension[receveur].extension[posteComptable].valueString = "021001"
* extension[receveur].extension[telephone].valueString = "0380000000"

* extension[parametresTva].extension[exploitationLettre].valueString = "E"
* extension[parametresTva].extension[exploitationCompte].valueString = "4456600000"

* extension[asap].extension[categorieCh].valueCodeableConcept.coding.system = "https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-category-cs"
* extension[asap].extension[categorieCh].valueCodeableConcept.coding.code = #27
* extension[asap].extension[natureJuridiqueCh].valueCodeableConcept.coding.system = "https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-legal-nature-cs"
* extension[asap].extension[natureJuridiqueCh].valueCodeableConcept.coding.code = #09
* extension[asap].extension[categorieTg].valueCodeableConcept.coding.system = "https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-category-cs"
* extension[asap].extension[categorieTg].valueCodeableConcept.coding.code = #20
* extension[asap].extension[natureJuridiqueTg].valueCodeableConcept.coding.system = "https://www.cpage.fr/ig/masterdata/common/CodeSystem/tiers-legal-nature-cs"
* extension[asap].extension[natureJuridiqueTg].valueCodeableConcept.coding.code = #07
