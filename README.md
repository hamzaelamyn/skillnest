# SkillNest — Base de Données du Catalogue de Cours

Bienvenue dans le dépôt de la base de données **SkillNest**, la plateforme de cours en ligne (gratuits et payants) couvrant des domaines variés tels que le Développement Web, la Data, le Design, le Marketing et les Langues.

Ce projet a été entièrement réalisé **en ligne de commande (CLI)** avec **Docker** et **MySQL**.

## Présentation du Projet

L'objectif de ce projet est de concevoir, créer, peupler et interroger une base de données relationnelle fiable pour gérer le catalogue de cours de SkillNest.

### Règles de gestion principales :

* Chaque cours appartient à **une seule catégorie**.
* Une catégorie regroupe **plusieurs cours** (relation **1:N**).
* Il est impossible de supprimer une catégorie contenant encore des cours (`ON DELETE RESTRICT`).
* Si l'identifiant d'une catégorie est modifié, la mise à jour est automatiquement répercutée sur les cours associés (`ON UPDATE CASCADE`).

## Technologies & Outils Utilisés

* **SGBD :** MySQL (`mysql:latest`)
* **Conteneurisation :** Docker (conteneur `skillnest-db`)
* **Modélisation (ERD) :** draw.io / dbdiagram.io
* **Interface :** Terminal / Ligne de commande (CLI) exclusivement
* **Versioning :** Git & GitHub

## Structure de la Base de Données (`skillnest_db`)

La base de données `skillnest_db` est composée de deux tables reliées par une clé étrangère.

### 1. Table `categories`

Permet de classer les cours par thématique.

| Colonne | Type SQL | Null | Clé | Valeur par défaut | Extra | Description |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `int` | `NO` | `PRI` | `NULL` | `auto_increment` | Identifiant unique de la catégorie |
| `nom` | `varchar(100)` | `NO` | `UNI` | `NULL` | — | Nom de la catégorie (obligatoire et unique) |
| `description` | `text` | `YES` | — | `NULL` | — | Description facultative de la catégorie |
| `date_creation` | `date` | `YES` | — | `curdate()` | `DEFAULT_GENERATED` | Date de création (date du jour par défaut) |

### 2. Table `courses`

Contient l'ensemble des cours du catalogue et leurs informations clés.

| Colonne | Type SQL | Null | Clé | Valeur par défaut | Extra | Description |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `int` | `NO` | `PRI` | `NULL` | `auto_increment` | Identifiant unique du cours |
| `category_id` | `int` | `NO` | `MUL` | `NULL` | — | Clé étrangère vers `categories(id)` (`ON DELETE RESTRICT ON UPDATE CASCADE`) |
| `titre` | `varchar(150)` | `NO` | — | `NULL` | — | Titre du cours |
| `description` | `varchar(255)` | `YES` | — | `NULL` | — | Description courte du cours |
| `formateur` | `varchar(100)` | `NO` | — | `NULL` | — | Nom du formateur |
| `niveau` | `varchar(48)` | `YES` | — | `debutant` | — | Niveau du cours (`debutant`, `intermediaire`, `avance`) |
| `langue` | `varchar(48)` | `YES` | — | `fr` | — | Langue du cours (`fr`, `ar`, `en`) |
| `hours` | `int` | `YES` | — | `0` | — | Durée en heures (`CHECK (hours > 0)`) |
| `prix` | `decimal(12,2)` | `YES` | — | `0.00` | — | Prix en DH (`CHECK (prix >= 0)`) |
| `note` | `decimal(2,1)` | `YES` | — | `0.0` | — | Note entre 0 et 5 avec une décimale |
| `members` | `int` | `YES` | — | `0` | — | Nombre d'inscrits (`CHECK (members >= 0)`) |
| `status` | `varchar(48)` | `YES` | — | `brouillon` | — | État du cours (`publie` ou `brouillon`) |
| `date_publication` | `date` | `YES` | — | `NULL` | — | Date de publication facultative |

## Architecture du Dépôt

Chaque fichier SQL a un rôle unique et précis :

```
skillnest/
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── statistiques.sql
└── README.md
```

## Commandes Docker & MySQL Utilisées

### 1. Lancer le conteneur MySQL

```bash
docker run --name skillnest-db \
  -e MYSQL_ROOT_PASSWORD=takachii \
  -d -p 3306:3306 \
  mysql:latest
```

### 2. Vérifier que le conteneur est en cours d'exécution

```bash
docker ps
```

### 3. Se connecter à MySQL depuis le terminal

```bash
docker exec -it skillnest-db mysql -u root -ptakachii
```

### 4. Vérifier les tables et leur structure (une fois connecté)

```sql
USE skillnest_db;
SHOW TABLES;
DESCRIBE categories;
DESCRIBE courses;
```

### 5. Arrêter / Redémarrer le conteneur

```bash
docker stop skillnest-db
docker start skillnest-db
```

## Ordre d'Exécution des Scripts

Pour initialiser la base de données proprement depuis zéro et exécuter l'ensemble des requêtes, lancez les scripts **dans cet ordre strict** depuis la racine du projet :

### 1. `schema.sql` (Création de la structure)

Supprime la base existante (`DROP DATABASE IF EXISTS skillnest_db;`), la recrée et ajoute les tables `categories` et `courses` avec leurs contraintes.

```bash
docker exec -i skillnest-db mysql -u root -ptakachii < schema.sql
```

### 2. `seed.sql` (Insertion des données)

Insère au moins 6 catégories et 25 cours variés (3 niveaux, 3 langues, 8 formateurs, 5 cours gratuits, 4 brouillons, publiés sur plusieurs mois).

```bash
docker exec -i skillnest-db mysql -u root -ptakachii skillnest_db < seed.sql
```

### 3. `crud.sql` (Manipulation & Tests de contraintes)

Exécute les ajouts de cours, la publication d'un brouillon, l'incrémentation des inscrits (`members`), la promotion de -20%, la suppression d'un cours, ainsi que les tests d'erreur sur les contraintes (suppression d'une catégorie non vide, durée à 0, nom de catégorie en doublon).

```bash
docker exec -i skillnest-db mysql -u root -ptakachii skillnest_db < crud.sql
```

### 4. `queries.sql` (Consultation & Statistiques)

Exécute toutes les requêtes de recherche (`WHERE`, `BETWEEN`, `LIKE`, `IN`, `ORDER BY`, `LIMIT`, `DISTINCT`, `IS NULL`) et d'analyse statistique (`COUNT`, `AVG`, `ROUND`, `MIN`, `MAX`, `SUM`, `GROUP BY`, `HAVING`).

```bash
docker exec -i skillnest-db mysql -u root -ptakachii skillnest_db < queries.sql
```