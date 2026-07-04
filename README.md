# 🍲 Faso Food

Application mobile Flutter de livraison de repas faits maison, connectant clients et cuisiniers locaux.

> ⚠️ **Mode démonstration** — Cette version du frontend fonctionne entièrement avec des données simulées en mémoire. Aucune requête HTTP n'est effectuée, aucun backend n'est requis pour la faire tourner. L'architecture a été pensée pour permettre une connexion facile à l'API REST existante dans un second temps.

---

## 📱 Aperçu

Faso Food permet à des cuisiniers locaux de proposer leurs plats faits maison, et aux clients de parcourir, commander et suivre leur livraison en temps réel.

L'application propose deux expériences distinctes selon le rôle de l'utilisateur :

- **Client** : parcourir les repas, filtrer par ville/catégorie/prix, commander, suivre sa livraison, laisser un avis.
- **Cuisinier** : créer son profil d'activité, gérer ses repas (CRUD), gérer le statut de ses commandes.

---

## 🛠️ Stack technique

| Élément | Choix |
|---|---|
| Framework | Flutter |
| Langage | Dart |
| Design | Material Design 3 |
| Gestion d'état | Provider |
| Navigation | go_router (StatefulShellRoute) |
| Architecture | Feature-First |

---

## 📂 Architecture du projet

```
lib/
├── core/
│   ├── constants/        # Constantes globales (villes, catégories, images)
│   ├── theme/             # Couleurs et thème Material 3
│   └── router/            # Configuration go_router
│
├── data/
│   ├── models/            # Modèles de données (User, Meal, Order, Review, Cook...)
│   └── dummy/             # Jeux de données simulées (mode démo)
│
├── features/
│   ├── auth/              # Connexion / Inscription
│   ├── home/              # Accueil, recherche, filtres
│   ├── meals/              # Détail repas, CRUD repas (cuisinier)
│   ├── cart/               # Panier + Paiement
│   ├── orders/             # Liste des commandes + suivi (timeline)
│   ├── reviews/            # Avis clients
│   ├── cooks/              # Profil cuisinier
│   └── profile/            # Profil utilisateur
│
├── widgets/                # Composants réutilisables (MealCard, AssetPlaceholder...)
└── main.dart               # Point d'entrée de l'application
```

Chaque feature suit la structure `screens/` + `provider/`, ce qui facilite le remplacement futur des données simulées par de vrais appels API (il suffira de modifier les providers, sans toucher aux écrans).

---

## 🚀 Installation

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installé (`flutter --version` pour vérifier)
- Un émulateur Android configuré ou un appareil physique en mode débogage USB

### Étapes

1. Cloner le projet
   ```bash
   git clone <url-du-repo>
   cd fasofood
   ```

2. Installer les dépendances
   ```bash
   flutter pub get
   ```

3. Vérifier qu'un appareil Android est bien détecté
   ```bash
   flutter devices
   ```

4. Lancer l'application
   ```bash
   flutter run
   ```

---

## 🎨 Assets

Les images de repas et avatars sont chargées depuis `assets/images/` et `assets/avatars/`. En leur absence, un joli placeholder orange dégradé s'affiche automatiquement (widget `AssetPlaceholder`) — l'application reste donc fonctionnelle même sans les vraies images.

Images attendues (facultatives) :

```
assets/images/riz_gras.jpg
assets/images/poulet_braise.jpg
assets/images/to.jpg
assets/images/attieke.jpg
assets/images/pizza.jpg
assets/images/burger.jpg
assets/images/salade.jpg
assets/images/dessert.jpg
assets/avatars/default_avatar.png
assets/avatars/default_cook.png
```

---

## ✨ Fonctionnalités principales

- 🔐 Authentification simulée (connexion / inscription avec choix du rôle Client / Cuisinier)
- 🏠 Accueil avec recherche, catégories, filtres (ville, prix, catégorie)
- 🍽️ Détail d'un repas avec Hero Animation et avis clients
- 🛒 Panier avec gestion des quantités et calcul automatique du total
- 💳 Paiement simulé avec indicateur de chargement et confirmation
- 📦 Suivi de commande en temps réel via une timeline animée (mise à jour automatique toutes les 3 secondes)
- ⭐ Système d'avis (notation + commentaire) après livraison
- 👤 Gestion du profil utilisateur
- 👨‍🍳 Espace cuisinier : création de profil d'activité, gestion complète des repas (CRUD), gestion du statut des commandes

---

## 🔌 Passage en production (connexion au backend)

L'architecture Feature-First isole la logique de données dans les providers (`lib/features/*/provider/`). Pour connecter l'application au backend réel :

1. Remplacer les données simulées dans chaque provider par des appels HTTP (via `http` ou `dio`)
2. Ajouter un `datasources/remote/` par feature, en gardant les fake sources actuelles en `datasources/fake/` pour les tests
3. Introduire un vrai système d'authentification (JWT) dans `AuthProvider`

Aucun écran ne devrait avoir besoin d'être modifié — seule la source des données change.

---

## 📄 Licence

Projet réalisé dans le cadre d'un développement académique / démonstration.
```