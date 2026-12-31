# Projet XML – Gestion des relevés bancaires

## Présentation

Ce projet consiste à concevoir un système de gestion des relevés de comptes bancaires à partir de documents XML.

Il permet de représenter les informations d'un compte, de suivre les opérations bancaires et de distinguer les mouvements de crédit et de débit.

## Objectifs du travail

Le projet comprend les étapes suivantes :

1. Représentation graphique de la structure de l'arbre XML.
2. Création d'une DTD pour définir la structure du document.
3. Création d'un document XML valide basé sur la DTD.
4. Création d'un schéma XML (XSD).
5. Création d'un document XML valide basé sur le schéma XSD.
6. Transformation du document XML en HTML pour afficher toutes les opérations et calculer les totaux des crédits et des débits.
7. Création d'une deuxième transformation HTML affichant uniquement les opérations de type CREDIT.

## Technologies utilisées

- **XML :** structuration des données bancaires.
- **DTD :** définition des règles de structure du document.
- **XSD :** validation et définition des types de données.
- **XPath :** sélection des éléments et des attributs XML.
- **XSLT :** transformation des documents XML.
- **HTML et CSS :** présentation des résultats.
- **Oxygen XML Editor :** création, validation et transformation des documents.

## Organisation du projet

| Fichier / Dossier | Description |
|---|---|
| `releve.dtd` | Définition de la DTD |
| `releve-dtd.xml` | Document XML associé à la DTD |
| `releve.xsd` | Schéma XML |
| `releve-xsd.xml` | Document XML associé au XSD |
| `releve-complet.xsl` | Transformation de toutes les opérations |
| `releve-credits.xsl` | Transformation des opérations de crédit uniquement |
| `resultats/` | Pages HTML générées |
| `screenshots/` | Captures des résultats obtenus |

## Résultats obtenus

### 1. Schéma XML (XSD)

Présentation du schéma réalisé dans Oxygen XML Editor.

![Schéma XML](screenshots/01-schema-xsd.png)

### 2. Relevé bancaire complet

Cette transformation affiche les informations du compte, toutes les opérations bancaires ainsi que le total des crédits et des débits.

![Relevé bancaire complet](screenshots/02-releve-complet.png)

### 3. Opérations de crédit

Cette transformation affiche uniquement les opérations de type CREDIT, avec le nombre d'opérations et le montant total correspondant.

![Opérations de crédit](screenshots/03-releve-credits.png)

## Conclusion

Ce travail a permis de mettre en pratique les principales technologies XML, depuis la définition et la validation des structures avec DTD et XSD jusqu'à la transformation des données bancaires en pages HTML à l'aide de XSLT.