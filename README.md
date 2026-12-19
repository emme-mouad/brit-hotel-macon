# 🏨 Brit Hotel – Gestion hôtelière et réservation en ligne

Gestion des hôtels du réseau **Brit Hotel** et réservation en ligne, réalisées en binôme dans le cadre du **BTS SIO option SLAM** (2ᵉ année, Lycée Lamartine – Mâcon).

Le projet suit un cahier des charges en trois phases autour d'une **base de données centralisée**, commune à tous les hôtels du groupe :

| Phase | Application | Utilisateurs | Technologies | État |
|---|---|---|---|---|
| **1** | Application de bureau *back-office* | Gérant de l'hôtel | C#, WinForms, .NET Framework 4.8, Entity Framework 6, SQL Server | ✅ Réalisée |
| **2** | Site Internet *front-office* | Clients | PHP 8.3, Laravel 12 (Eloquent), Bootstrap 5, MySQL | ✅ Réalisée |
| **3** | Application mobile | Clients / personnel | Android (Java), API REST JSON | À venir |

> Projet réalisé **en binôme** avec [Dorian LORON MORRA](https://github.com/airnod) – septembre à décembre 2026.

![Site Internet – accueil](screenshots/web-accueil.jpg)

---

## Sommaire

- [Phase 1 – Application C#](#phase-1--application-c)
- [Phase 2 – Site Laravel](#phase-2--site-laravel)
- [Base de données](#base-de-données)
- [Installation](#installation)
- [Structure du dépôt](#structure-du-dépôt)
- [Compétences mises en œuvre](#compétences-mises-en-œuvre)

---

## Phase 1 – Application C#

Application Windows Forms (interface MDI) permettant au gérant d'un hôtel d'administrer les données de son hôtel dans la base centralisée.

**Fonctionnalités**

| User story | Formulaire | Description | Développeur |
|---|---|---|---|
| US1 | `FrmConnexion` | Connexion avec le numéro de l'hôtel et son mot de passe, vérifié avec **Argon2** | Mouad |
| US2 | `FrmHotel` | Informations de l'hôtel, **équipements** (avec leurs logos) et changement du mot de passe | Dorian |
| US3 | `FrmChambres` | Ajout et suppression des **chambres** (suppression impossible si la chambre est réservée) | Mouad |
| US4 | `FrmReservations` | **Réservations** de l'hôtel, filtrées par date de début ou de fin | Dorian |
| US5 | `FrmVisualiserClients` | Fiche d'un **client** et toutes ses réservations, dans tous les hôtels du groupe | Mouad |
| US6 | `FrmFicheClient` | Création et modification des **fiches clients** (mot de passe haché) | Dorian |

| Connexion | Informations de l'hôtel |
|---|---|
| ![Connexion](screenshots/app-connexion.png) | ![Informations de l'hôtel](screenshots/app-hotel.png) |
| **Gestion des chambres** | **Réservations filtrées par date** |
| ![Chambres](screenshots/app-chambres.png) | ![Réservations](screenshots/app-reservations.png) |
| **Visualiser un client** | **Fiche client** |
| ![Visualiser un client](screenshots/app-visualiser-client.png) | ![Fiche client](screenshots/app-fiche-client.png) |

**Points techniques**

- Accès aux données avec **Entity Framework 6** (*Database First*) et des requêtes **LINQ** : aucune requête SQL écrite à la main
- Mots de passe des hôtels et des clients **hachés avec Argon2** (`Isopoh.Cryptography.Argon2`), jamais stockés ni affichés en clair
- Gestion des exceptions (`try / catch`) autour de chaque accès à la base, avec des messages clairs dans l'interface
- Contrôle des saisies : champs vides, nombres, longueurs maximales, format et unicité du mail
- Interface MDI : un seul exemplaire de chaque formulaire, charte graphique commune (classe `Charte`)
- Architecture MVC : modèle Entity, vues (formulaires), contrôleurs (méthodes événementielles)

---

## Phase 2 – Site Laravel

Site Internet permettant aux clients de découvrir les hôtels du réseau, de créer leur compte, de réserver des chambres et de retrouver leurs réservations.

🌐 **Site en ligne : [brit-hotel.airnod.fr](https://brit-hotel.airnod.fr)** (hébergement o2switch)

**Fonctionnalités**

| User story | Page | Description | Développeur |
|---|---|---|---|
| US1 | `/hotels` | Tous les **hôtels** : adresse, téléphone, nombre de chambres, équipements et photos | Mouad |
| US2 | `/rechercher` | Choix d'un hôtel dans une liste déroulante et affichage de sa **fiche complète** | Dorian |
| US3 | `/client` | Création d'un **compte client** (mail unique, mot de passe haché) | Mouad |
| US4 | `/connexion` | **Connexion** et déconnexion, avec un menu adapté au client connecté | Dorian |
| US5 | `/reservation` | **Réservation** : hôtel, dates du séjour et choix de plusieurs chambres disponibles | Mouad |
| US6 | `/reservations` | **Réservations** du client : hôtel, dates, chambres, avec un récapitulatif | Dorian |

| Nos hôtels | Fiche d'un hôtel |
|---|---|
| ![Nos hôtels](screenshots/web-hotels.jpg) | ![Fiche d'un hôtel](screenshots/web-fiche-hotel.jpg) |
| **Créer un compte** | **Connexion** |
| ![Créer un compte](screenshots/web-creer-compte.jpg) | ![Connexion](screenshots/web-connexion.jpg) |
| **Réserver des chambres** | **Mes réservations** |
| ![Réservation](screenshots/web-reservation.jpg) | ![Mes réservations](screenshots/web-mes-reservations.jpg) |

<p align="center"><img src="screenshots/web-mobile.jpg" alt="Affichage sur téléphone" width="480"></p>

**Points techniques**

- Architecture **MVC** de Laravel : routes nommées (`routes/web.php`), trois contrôleurs (`hotelC`, `clientC`, `reservationC`) et des vues PHP (`…V.php`) avec un menu et un pied de page communs
- Accès aux données avec l'ORM **Eloquent** : modèles générés à partir de la base existante, relations entre hôtels, chambres, équipements, photos, clients et réservations
- Mots de passe des clients **hachés avec bcrypt** (`Hash::make` / `Hash::check`) ; client connecté gardé en session (sessions stockées en base)
- Pages de réservation réservées aux clients connectés (redirection vers la connexion sinon)
- Chambres disponibles calculées par une sous-requête qui exclut les chambres déjà réservées sur les dates choisies
- Formulaires protégés par un **jeton CSRF** et contrôles de saisie (champs obligatoires, format du mail, mot de passe de 8 caractères minimum, dates, mail déjà utilisé)
- Interface **responsive** avec Bootstrap 5 et une charte graphique propre (`public/css/brithotel.css`) : carrousel de photos, affichage adapté au téléphone

---

## Base de données

Base `bdhotel_mouaddorian`, fournie avec le cahier des charges et complétée par un jeu d'essai : **SQL Server** pour la phase 1, **MySQL** pour la phase 2.

![Modèle de données](screenshots/modele-donnees.png)

Tables : `hotel`, `chambre`, `client`, `reservation`, `chambre_reservation` (réservation ↔ chambre), `equipement`, `equipement_hotel` (hôtel ↔ équipement), `photo`.

En phase 2, les mêmes tables sont nommées au pluriel, selon la convention de Laravel (`hotels`, `chambres`, `clients`, `reservations`…), et la base contient aussi les tables internes de Laravel (`sessions`, `cache`, `migrations`…).

| Script | Phase | Contenu (structure + données) |
|---|---|---|
| [`database/bdhotel_mouaddorian.sql`](database/bdhotel_mouaddorian.sql) | 1 – SQL Server | 14 hôtels, 715 chambres, 7 clients, 9 réservations |
| [`database/bdhotel_mouaddorian_mysql.sql`](database/bdhotel_mouaddorian_mysql.sql) | 2 – MySQL | 14 hôtels, 715 chambres, 13 clients, 35 réservations |

---

## Installation

### Prérequis

- Visual Studio 2022 avec la charge de travail *Développement .NET Desktop*, SQL Server (2019 ou plus récent) et SQL Server Management Studio – phase 1
- [WampServer](https://www.wampserver.com/) (Apache, PHP 8.3, MySQL 8.4) et [Composer](https://getcomposer.org/) – phase 2

### 1. Base de données

**Phase 1 (SQL Server)**

1. Ouvrir `database/bdhotel_mouaddorian.sql` dans SQL Server Management Studio
2. L'exécuter : le script crée la base `bdhotel_mouaddorian` avec toutes ses données

**Phase 2 (MySQL)**

1. Importer `database/bdhotel_mouaddorian_mysql.sql` sur le serveur **MySQL** de WampServer (pas MariaDB), avec phpMyAdmin ou en ligne de commande :
   ```
   mysql -u root < database/bdhotel_mouaddorian_mysql.sql
   ```
2. Le script crée la base `bdhotel_mouaddorian` avec toutes ses données, y compris les tables internes de Laravel

### 2. Application C#

1. Ouvrir `application-csharp/Hotel.sln` dans Visual Studio
2. Vérifier la chaîne de connexion dans `App.config` : elle pointe vers le serveur `DESKTOP-I007MJU` de l'environnement du lycée ; sur un autre poste, remplacer `data source` par le nom de votre serveur SQL (par exemple `localhost`)
3. Lancer avec **F5** – les paquets NuGet (Entity Framework, Argon2) sont restaurés automatiquement

### 3. Site Laravel

1. Copier le dossier `site-laravel` dans `C:\wamp64\www\`
2. Dans ce dossier, installer les dépendances et créer la configuration :
   ```
   composer install
   copy .env.example .env
   php artisan key:generate
   ```
3. Vérifier les paramètres de la base dans `.env` (par défaut : `bdhotel_mouaddorian`, utilisateur `root`, sans mot de passe)
4. Ouvrir http://localhost/site-laravel/public

> ⚠️ Ne jamais lancer `php artisan migrate:fresh` : cette commande supprime toutes les tables de la base, y compris celles du cahier des charges.

### Connexion

- **Application C#** : chaque hôtel se connecte avec son numéro et le mot de passe `password` suivi de ce numéro, par exemple **103** / `password103` (hôtel MACON - CENTRE)
- **Site Laravel** : chaque client du jeu d'essai se connecte avec son adresse mail et le mot de passe `password` suivi de son numéro, par exemple **kevin.giraud@gmail.com** / `password1`

> ⚠️ Ces mots de passe et les identifiants `root` sans mot de passe sont des données de démonstration de l'environnement local, à ne pas utiliser en production.

---

## Structure du dépôt

```
brit-hotel-macon/
├── application-csharp/      # Phase 1 – solution Visual Studio (WinForms + Entity Framework)
│   └── Hotel/               # Formulaires, modèle Entity, ressources
├── site-laravel/            # Phase 2 – site Laravel
│   ├── app/                 # Contrôleurs (hotelC, clientC, reservationC) et modèles Eloquent
│   ├── resources/views/     # Vues PHP (menu, pied de page, une vue par page)
│   ├── routes/web.php       # Routes du site
│   └── public/              # Point d'entrée, feuille de style, logos et photos des hôtels
├── database/                # Scripts SQL (SQL Server et MySQL)
├── docs/                    # Dossiers de projet (PDF)
└── screenshots/             # Captures d'écran
```

---

## Compétences mises en œuvre

- Analyse d'un cahier des charges et découpage en *user stories*
- Travail en équipe *Scrum* en binôme, organisation des tâches sur Notion
- Exploitation d'une base de données relationnelle (SQL Server et MySQL)
- Développement d'une application de bureau événementielle en **C# / .NET** avec un ORM (**Entity Framework**)
- Développement d'un site web dynamique avec le framework **Laravel** (MVC, ORM **Eloquent**)
- Sécurisation : mots de passe hachés (**Argon2**, **bcrypt**), jeton CSRF, contrôles de saisie
- Interface responsive et mise en ligne du site chez un hébergeur
- Tests (cahier de recette, jeu d'essai) et gestion des exceptions
- Gestion de versions avec Git / GitHub : une branche par développeur, puis intégration

📄 Les dossiers de projet détaillés sont disponibles dans [`docs/`](docs/).

---

**Mouad TOUNANI** – Étudiant en BTS SIO SLAM · [Portfolio](https://emme-mouad.github.io) · [LinkedIn](https://www.linkedin.com/in/mouad-tounani-312a82385/)

Projet co-réalisé avec **Dorian LORON MORRA** ([@airnod](https://github.com/airnod)).

*Projet pédagogique : Brit Hotel est cité uniquement comme contexte de l'exercice.*
