# MedRoute — Espace Coursier (Application Mobile Flutter)

Application mobile critique de traçabilité des circuits de prélèvement biologique, conçue selon l'architecture **Feature-First + Clean Architecture** (`domain`, `data`, `presentation`).

## 1. Architecture Technique

- **Frontend** : Flutter (Dart 3) avec Design System Terrain haute ergonomie (cibles tactiles `>= 56-62dp` utilisables avec des gants, contraste élevé).
- **State Management** : `flutter_riverpod` (`NotifierProvider`, `Provider.family`).
- **Navigation** : `go_router` avec redirection automatique selon l'authentification, le rôle `courier` et le statut actif du compte.
- **Offline-First & Sécurité Santé** : Stockage local chiffré **AES-256** (`hive_flutter` + clé stockée dans le trousseau matériel via `flutter_secure_storage`) et file de synchronisation FIFO (`connectivity_plus`).
- **Concurrence** : Compression JPEG des preuves photographiques déportée dans un `Isolate` séparé via `compute()`.
- **Backend & Temps Réel** : Supabase (`supabase_flutter`) pour l'authentification, la base PostgreSQL, le bucket Storage et les flux Realtime (courses urgentes & révocation de compte).

## 2. Lancement et Tests Immédiats

### Prérequis
- Flutter SDK with Dart `>= 3.12.0`

### Installation et exécution
```bash
flutter pub get
flutter test
flutter run
```

> **Note sur les fichiers générés** : Les modèles `freezed` et `json_serializable` incluent déjà leurs fichiers `.freezed.dart` et `.g.dart` à jour pour permettre une exécution immédiate. Pour les régénérer après modification :
> ```bash
> dart run build_runner build
> ```

## 3. Comptes de Démonstration Intégrés

Sans variable d'environnement, l'application démarre automatiquement en **Mode Démonstration autonome** :

| Scénario | Email | Mot de passe | Code PIN |
| :--- | :--- | :--- | :--- |
| **Coursier actif habilité** | `coursier@medroute.fr` | `MedRoute2026!` | `2580` |
| **Compte révoqué par l'admin** | `suspendu@medroute.fr` | `MedRoute2026!` | — |
| **Rôle non autorisé (Admin)** | `admin@medroute.fr` | `MedRoute2026!` | — |

Sur le tableau de bord, le bouton **« Simuler Urgence »** permet de tester l'injection temps réel d'une course urgente en tête de tournée.

## 4. Connexion au Backend Supabase (Production / Équipe Admin)

1. Exécuter le script `supabase/schema.sql` dans l'éditeur SQL de votre projet Supabase.
2. Créer un bucket Storage nommé `biological-proofs`.
3. Lancer l'application avec vos clés :
```bash
flutter run \
  --dart-define=SUPABASE_URL=https://votre-projet.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=votre-cle-anon
```
