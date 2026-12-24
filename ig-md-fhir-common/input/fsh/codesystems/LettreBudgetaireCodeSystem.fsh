// =============================================
// CodeSystem: Lettre budgétaire
// =============================================

CodeSystem: LettreBudgetaireCS
Id: lettre-budgetaire-cs
Title: "Lettre budgétaire"
Description: """Lettres mnémotechniques de la nomenclature nationale des lettres budgétaires, définie par
l'instruction budgétaire et comptable **M21** (Tome 1, Annexe 2) et publiée chaque année sur le portail
des collectivités locales (https://www.collectivites-locales.gouv.fr). Une lettre identifie un budget
(budget général, budgets annexes : longs séjours, EHPAD, écoles paramédicales, etc.) d'un établissement.

Le code est la lettre (un caractère). Une lettre peut avoir plusieurs versions datées, avec des libellés
successifs : ce CodeSystem ne publie qu'un concept par lettre, celui de la période la plus récente. Les
dates de début et de fin de validité sont portées par les propriétés `dateValid` et `dateFin` ; une lettre
qui disparaît de l'annexe n'est pas supprimée, elle reçoit une date de fin et passe en `deprecated`. Le
libellé court est la désignation du concept.

Aucune lettre propre à un établissement ou à un client : la liste est celle de l'annexe M21. La restriction
des lettres autorisées par entité juridique relève d'une autre ressource de Master Data."""
* ^version = "1.0.0"
* ^status = #active
* ^experimental = false
* ^publisher = "Instruction budgétaire et comptable M21 (collectivites-locales.gouv.fr)"
* ^contact.name = "CPage (diffusion FHIR)"
* ^contact.telecom.system = #url
* ^contact.telecom.value = "https://www.cpage.fr"
* ^copyright = "Source : instruction budgétaire et comptable M21, Tome 1, Annexe 2 (lettres mnémotechniques). Données publiques issues de la réglementation budgétaire et comptable des établissements publics de santé."
* ^caseSensitive = true
* ^content = #complete
* ^count = 23
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"

* ^property[+].code = #dateValid
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateValid"
* ^property[=].description = "Date de validité d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #dateMaj
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateMaj"
* ^property[=].description = "Date de mise à jour d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #dateFin
* ^property[=].uri = "https://smt.esante.gouv.fr/fhir/concept-properties#dateFin"
* ^property[=].description = "Date de fin d'exploitation d'un code concept"
* ^property[=].type = #dateTime
* ^property[+].code = #deprecationDate
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#deprecationDate"
* ^property[=].description = "Date Concept was deprecated"
* ^property[=].type = #dateTime
* ^property[+].code = #status
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[=].description = "A property that indicates the status of the concept."
* ^property[=].type = #code
* ^property[+].code = #retirementDate
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#retirementDate"
* ^property[=].description = "Date Concept was retired"
* ^property[=].type = #dateTime

* #A "DOTATION NON AFFECTEE"
* #A ^designation[+].language = #fr-FR
* #A ^designation[=].use = http://snomed.info/sct#900000000000013009
* #A ^designation[=].value = "D N A"
* #A ^property[+].code = #dateValid
* #A ^property[=].valueDateTime = "1988-01-01T00:00:00+01:00"
* #A ^property[+].code = #status
* #A ^property[=].valueCode = #active

* #B "SLD SOINS DE LONGUE DUREE"
* #B ^designation[+].language = #fr-FR
* #B ^designation[=].use = http://snomed.info/sct#900000000000013009
* #B ^designation[=].value = "SLD"
* #B ^property[+].code = #dateValid
* #B ^property[=].valueDateTime = "2009-01-01T00:00:00+01:00"
* #B ^property[+].code = #status
* #B ^property[=].valueCode = #active

* #C "ECOLES PARAMEDICALES"
* #C ^designation[+].language = #fr-FR
* #C ^designation[=].use = http://snomed.info/sct#900000000000013009
* #C ^designation[=].value = "ECOLES PARAMEDICALES"
* #C ^property[+].code = #dateValid
* #C ^property[=].valueDateTime = "2005-01-01T00:00:00+01:00"
* #C ^property[+].code = #status
* #C ^property[=].valueCode = #active

* #D "DOTATION NON AFFECTEE"
* #D ^designation[+].language = #fr-FR
* #D ^designation[=].use = http://snomed.info/sct#900000000000013009
* #D ^designation[=].value = "DOTATION N.A"
* #D ^property[+].code = #dateValid
* #D ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #D ^property[+].code = #dateFin
* #D ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #D ^property[+].code = #deprecationDate
* #D ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #D ^property[+].code = #status
* #D ^property[=].valueCode = #deprecated

* #E "EHPAD ETAB.HEBERG PERS.AGEES DEPENDANTES"
* #E ^designation[+].language = #fr-FR
* #E ^designation[=].use = http://snomed.info/sct#900000000000013009
* #E ^designation[=].value = "E.H.P.A.D."
* #E ^property[+].code = #dateValid
* #E ^property[=].valueDateTime = "2009-01-01T00:00:00+01:00"
* #E ^property[+].code = #status
* #E ^property[=].valueCode = #active

* #F "ACCUEIL DE JOUR THERAPEUTIQUE"
* #F ^designation[+].language = #fr-FR
* #F ^designation[=].use = http://snomed.info/sct#900000000000013009
* #F ^designation[=].value = "ACC JOUR THER"
* #F ^property[+].code = #dateValid
* #F ^property[=].valueDateTime = "2008-01-01T00:00:00+01:00"
* #F ^property[+].code = #status
* #F ^property[=].valueCode = #active

* #G "MAISON DE RETRAITE"
* #G ^designation[+].language = #fr-FR
* #G ^designation[=].use = http://snomed.info/sct#900000000000013009
* #G ^designation[=].value = "MAISON RETRAITE"
* #G ^property[+].code = #dateValid
* #G ^property[=].valueDateTime = "1986-01-01T00:00:00+01:00"
* #G ^property[+].code = #dateFin
* #G ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #G ^property[+].code = #deprecationDate
* #G ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #G ^property[+].code = #status
* #G ^property[=].valueCode = #deprecated

* #H "BUDGET GENERAL"
* #H ^designation[+].language = #fr-FR
* #H ^designation[=].use = http://snomed.info/sct#900000000000013009
* #H ^designation[=].value = "GENERAL"
* #H ^property[+].code = #dateValid
* #H ^property[=].valueDateTime = "1973-04-01T00:00:00+01:00"
* #H ^property[+].code = #status
* #H ^property[=].valueCode = #active

* #I "ECOLE DE CADRES"
* #I ^designation[+].language = #fr-FR
* #I ^designation[=].use = http://snomed.info/sct#900000000000013009
* #I ^designation[=].value = "ECOLE CADRES"
* #I ^property[+].code = #dateValid
* #I ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #I ^property[+].code = #dateFin
* #I ^property[=].valueDateTime = "1988-01-31T00:00:00+01:00"
* #I ^property[+].code = #deprecationDate
* #I ^property[=].valueDateTime = "1988-01-31T00:00:00+01:00"
* #I ^property[+].code = #status
* #I ^property[=].valueCode = #deprecated

* #J "MAISON DE RETRAITE"
* #J ^designation[+].language = #fr-FR
* #J ^designation[=].use = http://snomed.info/sct#900000000000013009
* #J ^designation[=].value = "MAISON RETRAITE"
* #J ^property[+].code = #dateValid
* #J ^property[=].valueDateTime = "2005-01-01T00:00:00+01:00"
* #J ^property[+].code = #status
* #J ^property[=].valueCode = #active

* #K "HOSPICE"
* #K ^designation[+].language = #fr-FR
* #K ^designation[=].use = http://snomed.info/sct#900000000000013009
* #K ^designation[=].value = "HOSPICE"
* #K ^property[+].code = #dateValid
* #K ^property[=].valueDateTime = "1988-01-01T00:00:00+01:00"
* #K ^property[+].code = #status
* #K ^property[=].valueCode = #active

* #M "HONORAIRES MEDICAUX"
* #M ^designation[+].language = #fr-FR
* #M ^designation[=].use = http://snomed.info/sct#900000000000013009
* #M ^designation[=].value = "HONOR. MED."
* #M ^property[+].code = #dateValid
* #M ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #M ^property[+].code = #dateFin
* #M ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #M ^property[+].code = #deprecationDate
* #M ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #M ^property[+].code = #status
* #M ^property[=].valueCode = #deprecated

* #N "SOINS A DOMICILE"
* #N ^designation[+].language = #fr-FR
* #N ^designation[=].use = http://snomed.info/sct#900000000000013009
* #N ^designation[=].value = "SOINS DOMICILE"
* #N ^property[+].code = #dateValid
* #N ^property[=].valueDateTime = "1991-01-01T00:00:00+01:00"
* #N ^property[+].code = #status
* #N ^property[=].valueCode = #active

* #O "HOSPICE"
* #O ^designation[+].language = #fr-FR
* #O ^designation[=].use = http://snomed.info/sct#900000000000013009
* #O ^designation[=].value = "HOSPICE"
* #O ^property[+].code = #dateValid
* #O ^property[=].valueDateTime = "1985-01-01T00:00:00+01:00"
* #O ^property[+].code = #dateFin
* #O ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #O ^property[+].code = #deprecationDate
* #O ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #O ^property[+].code = #status
* #O ^property[=].valueCode = #deprecated

* #P "CENTRE ACTION MEDICO SOCIALE PRECOCE"
* #P ^designation[+].language = #fr-FR
* #P ^designation[=].use = http://snomed.info/sct#900000000000013009
* #P ^designation[=].value = "CAMSP"
* #P ^property[+].code = #dateValid
* #P ^property[=].valueDateTime = "2006-01-01T00:00:00+01:00"
* #P ^property[+].code = #status
* #P ^property[=].valueCode = #active

* #Q "CENTRE DE FORMATION"
* #Q ^designation[+].language = #fr-FR
* #Q ^designation[=].use = http://snomed.info/sct#900000000000013009
* #Q ^designation[=].value = "CTRE FORMATION"
* #Q ^property[+].code = #dateValid
* #Q ^property[=].valueDateTime = "1988-01-01T00:00:00+01:00"
* #Q ^property[+].code = #dateFin
* #Q ^property[=].valueDateTime = "1992-12-31T00:00:00+01:00"
* #Q ^property[+].code = #deprecationDate
* #Q ^property[=].valueDateTime = "1992-12-31T00:00:00+01:00"
* #Q ^property[+].code = #status
* #Q ^property[=].valueCode = #deprecated

* #R "EHPAD"
* #R ^designation[+].language = #fr-FR
* #R ^designation[=].use = http://snomed.info/sct#900000000000013009
* #R ^designation[=].value = "EHPAD ALIX"
* #R ^property[+].code = #dateValid
* #R ^property[=].valueDateTime = "2010-01-01T00:00:00+01:00"
* #R ^property[+].code = #status
* #R ^property[=].valueCode = #active

* #S "BUDGET ANNEXE DES CONSULT"
* #S ^designation[+].language = #fr-FR
* #S ^designation[=].use = http://snomed.info/sct#900000000000013009
* #S ^designation[=].value = "SOINS DENTAIRES"
* #S ^property[+].code = #dateValid
* #S ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #S ^property[+].code = #dateFin
* #S ^property[=].valueDateTime = "1984-12-31T00:00:00+01:00"
* #S ^property[+].code = #deprecationDate
* #S ^property[=].valueDateTime = "1984-12-31T00:00:00+01:00"
* #S ^property[+].code = #status
* #S ^property[=].valueCode = #deprecated

* #T "C.TRANSFUSION SANGUINE"
* #T ^designation[+].language = #fr-FR
* #T ^designation[=].use = http://snomed.info/sct#900000000000013009
* #T ^designation[=].value = "TRANSF SANGUINE"
* #T ^property[+].code = #dateValid
* #T ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #T ^property[+].code = #dateFin
* #T ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #T ^property[+].code = #deprecationDate
* #T ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #T ^property[+].code = #status
* #T ^property[=].valueCode = #deprecated

* #U "BUDGET SAMU"
* #U ^designation[+].language = #fr-FR
* #U ^designation[=].use = http://snomed.info/sct#900000000000013009
* #U ^designation[=].value = "S.A.M.U."
* #U ^property[+].code = #dateValid
* #U ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #U ^property[+].code = #dateFin
* #U ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #U ^property[+].code = #deprecationDate
* #U ^property[=].valueDateTime = "1987-12-31T00:00:00+01:00"
* #U ^property[+].code = #status
* #U ^property[=].valueCode = #deprecated

* #V "TOXICOMANIE"
* #V ^designation[+].language = #fr-FR
* #V ^designation[=].use = http://snomed.info/sct#900000000000013009
* #V ^designation[=].value = "TOXICOMANIE"
* #V ^property[+].code = #dateValid
* #V ^property[=].valueDateTime = "2001-01-01T00:00:00+01:00"
* #V ^property[+].code = #dateFin
* #V ^property[=].valueDateTime = "2004-12-31T00:00:00+01:00"
* #V ^property[+].code = #deprecationDate
* #V ^property[=].valueDateTime = "2004-12-31T00:00:00+01:00"
* #V ^property[+].code = #status
* #V ^property[=].valueCode = #deprecated

* #W "SECTEUR CARCERAL"
* #W ^designation[+].language = #fr-FR
* #W ^designation[=].use = http://snomed.info/sct#900000000000013009
* #W ^designation[=].value = "SECT. CARCERAL"
* #W ^property[+].code = #dateValid
* #W ^property[=].valueDateTime = "1992-01-01T00:00:00+01:00"
* #W ^property[+].code = #status
* #W ^property[=].valueCode = #active

* #Z "BUDGET Z"
* #Z ^designation[+].language = #fr-FR
* #Z ^designation[=].use = http://snomed.info/sct#900000000000013009
* #Z ^designation[=].value = "BUDGET Z"
* #Z ^property[+].code = #dateValid
* #Z ^property[=].valueDateTime = "1984-01-01T00:00:00+01:00"
* #Z ^property[+].code = #status
* #Z ^property[=].valueCode = #active
