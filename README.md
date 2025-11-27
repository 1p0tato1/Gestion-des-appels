# Projet Application 2025 - Groupe 12

Bienvenue sur le dépôt du projet d'application Web (Groupe 12). Ce projet est une application de gestion d'absences développée avec **Flask** (Python), **Bootstrap** (CSS) et **MariaDB**, entièrement conteneurisée avec **Docker**.

## 📋 Description

Cette application permet de gérer les absences des étudiants. Elle offre une interface pour visualiser, valider et gérer les enregistrements de présence.

**Technologies principales :**
*   **Backend :** Flask (Python 3.12)
*   **Frontend :** HTML, CSS et JavaScript
*   **Base de données :** MariaDB
*   **Conteneurisation :** Docker & Docker Compose


## 🚀 Prérequis

Avant de commencer, assurez-vous d'avoir installé les outils suivants sur votre machine :

*   [Docker Desktop](https://www.docker.com/products/docker-desktop/) (incluant Docker Compose)
*   Git

## 🛠️ Installation et Démarrage

1.  **Cloner le dépôt :**

    ```bash
    git clone https://devops.telecomste.fr/projet-application/2025/12.git
    cd 12
    ```

2.  **Lancer l'application :**

    Utilisez Docker Compose pour construire et démarrer les conteneurs.

    ```bash
    docker-compose up --build
    ```

    *L'option `--build` force la reconstruction des images si des changements ont été apportés au `Dockerfile` ou aux dépendances.*

3.  **Arrêter l'application :**

    Pour arrêter les conteneurs proprement :

    ```bash
    docker-compose down
    ```

## 🌐 Accès aux Services

Une fois l'application démarrée, vous pouvez accéder aux services suivants :

### 🖥️ Application Web
L'interface principale est accessible à l'adresse : [http://localhost:5000](http://localhost:5000)

#### Pages Principales

*   **Connexion :** [http://localhost:5000/login](http://localhost:5000/login)
*   **Accueil Professeur :** [http://localhost:5000/](http://localhost:5000/)
*   **Faire l'appel :** `http://localhost:5000/teacher/appel/<id_cours>` (ex: `/teacher/appel/1`, `/teacher/appel/2`...)
    > Faites l'appel et vous serez redirigé à la fin vers la page de récapitulatif. Vous pourrez y modifier les statuts des étudiants si nécessaire et valider l'appel.
*   **Administration Absences :** [http://localhost:5000/admin/absences](http://localhost:5000/admin/absences)
    > Permet de voir tous les récapitulatifs de tous les appels en tant qu'administrateur.

### 🗄️ Base de données (Adminer)
Pour voir et gérer la base de données, utilisez **Adminer** accessible à l'adresse : [http://localhost:8080](http://localhost:8080)

**Pour se connecter à la base de données via Adminer, utilisez les identifiants suivants :**

*   **Système de base de données :** MySQL
*   **Serveur (Hôte) :** `db`
*   **Utilisateur :** `root`
*   **Mot de passe :** `rootpass`
*   **Base de données :** `ma_base`


## 💻 Développement

### Ajouter une dépendance Python

1.  Ajoutez le nom du package dans le fichier `requirements.txt`.
2.  Reconstruisez le conteneur pour installer la nouvelle dépendance :
    ```bash
    docker-compose up --build
    ```

### Modifier la base de données

Les fichiers SQL placés dans le dossier `database/` sont exécutés automatiquement lors de la **première** création du volume de la base de données. Si vous modifiez le schéma, vous devrez peut-être supprimer le volume existant pour que les changements soient pris en compte (attention, cela efface les données) :

```bash
docker-compose down -v
docker-compose up --build
```

## 👥 Contributeurs

Ce projet a été réalisé par :

*   **FAYALA Hakim**
*   **LEUTHEREAU Martin**
*   **PICOUET Romane**
*   **RUGGIERO Hugo**
*   **SCAPPATICCI Lisa**


