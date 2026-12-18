# Delivery Service

Base de données MySQL pour gérer des livreurs (`couriers`) et leurs livraisons (`deliveries`), avec des requêtes SQL de recherche, de filtrage et de statistiques.

## Technologies utilisées

- MySQL 8.4
- Docker et Docker Compose
- Git / GitHub

## Structure du dépôt

```text
Delivery-Manager/
├── compose.yaml    # Configuration Docker pour MySQL 8.4
├── erd.png         # Diagramme entité-relation (ERD)
├── database.sql    # Création de la base et des tables
├── data.sql        # Insertion, modification et suppression des données
├── queries.sql     # 10 requêtes de filtrage + 9 requêtes de statistiques
├── bonus/          # Éléments bonus (optionnel)
└── README.md       # Documentation du projet
```

## Diagramme ERD

![ERD Delivery Service](./erd.png)

Relation : un livreur peut avoir plusieurs livraisons (`1-N`), et chaque livraison appartient à un seul livreur via `courier_id`.

## Ordre d'exécution

1. Démarrer le conteneur MySQL :

```bash
docker compose up -d
```

2. Créer la base et les tables :

```bash
docker exec -i mysql-dev mysql -u root -p<MYSQL_ROOT_PASSWORD> < database.sql
```

3. Insérer les données :

```bash
docker exec -i mysql-dev mysql -u root -p<MYSQL_ROOT_PASSWORD> < data.sql
```

4. Exécuter les requêtes de recherche, de filtrage et de statistiques :

```bash
docker exec -i mysql-dev mysql -u root -p<MYSQL_ROOT_PASSWORD> delivery_service < queries.sql
```

## Contenu des scripts

- `database.sql` : supprime et recrée `delivery_service`, puis crée `couriers` et `deliveries` avec leurs contraintes (`PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `ENUM`, `DEFAULT`, `FOREIGN KEY`).
- `data.sql` : insère 7 livreurs (dont 1 sans livraison) et 31 livraisons d'août à décembre 2026, passe `ORD-023` en `delivered` et supprime `ORD-031` (30 livraisons finales).
- `queries.sql` : contient les 10 requêtes de recherche/filtrage et les 9 requêtes de calcul et de statistiques.