# Guide du Code — Bright Ideas (`Bright-Ideas-Final`)

Ce document explique l'organisation complète du projet et le rôle de chaque module dans `backend/`, `frontend-web/` et `frontend-mobile/`.

---

## 1. Back-end (`backend/src/main/java/com/brightideas/`)

Architecture en couches Spring Boot 3.4.2 (Java 17 + MongoDB 8 / GridFS) :

- **`config/`**
  - `SecurityConfig.java` : Authentification stateless JWT (HS256), invalidation par `credentialsVersion`, hachage BCrypt(12), règles d'accès public/membre/`ADMIN` et configuration CORS (`CORS_ALLOWED_ORIGINS`).
  - `WebConfig.java`, `DevDataInitializer.java`, `AdminDataInitializer.java` : Ressources statiques et initialisation des données de démonstration.
- **`controller/`** (21 contrôleurs REST)
  - `AuthController.java`, `AccountController.java` : Inscription, connexion, mot de passe oublié/réinitialisation, export et suppression de compte.
  - `FeedController.java`, `PostController.java`, `CommentController.java`, `ReactionController.java`, `SavedPostController.java`, `EngagementController.java` : Fil d'actualité (Hot/New/Top), gestion des idées, réponses, réactions Fire/Ice et favoris.
  - `UserController.java`, `ProjectController.java` *(Sprint 1 & 2)* : Profils membres, compteurs réels, portfolio Workbench et gestion des badges.
  - `ReportSubmissionController.java` *(Sprint 2)* : Soumission de signalements sur idées (`POST /api/posts/{id}/reports`) et profils (`POST /api/users/{id}/reports`).
  - `AdminController.java`, `AdminManagementController.java` *(Sprint 2)* : Tableau de bord Staff, KPIs, modération des signalements, approbation des badges, suspension de comptes, masquage d'idées et journal d'audit.
  - `MediaController.java`, `UploadsController.java` : Upload et diffusion persistante des médias via **MongoDB GridFS** (`/uploads/{filename}`).
  - `MessagingController.java`, `TeamSpaceController.java`, `RealisationController.java` : Messagerie privée/groupe, espace d'équipe (tableau blanc, tâches, notes) et réalisations.
  - `GlobalExceptionHandler.java` : Normalisation des erreurs JSON `{ "message", "errors" }`.
- **`credits/`** : Système de crédits simulés *Sparks* et boutique de cadeaux (`CreditsController`, `CreditsService`, `CreditTransaction`).
- **`dto/`**, **`entity/`**, **`repository/`**, **`service/`** : Records Java immuables pour les requêtes/réponses, documents MongoDB, dépôts Spring Data et logique métier (`ProfileService`, `BadgeService`, `ReportSubmissionService`, `AdminService`, `MediaStorageService`).

---

## 2. Front-end Web (`frontend-web/src/`)

Application React 19 + Webpack 5 + i18next (FR/EN) :

- **`api.js`** : Porte d'entrée unique vers l'API REST (`API_URL` injecté au build par `webpack.config.js`).
- **`pages/`** :
  - `HomeFeedPage.jsx`, `SharePostPage.jsx`, `SavedPostsPage.jsx`, `AuthPage.jsx`, `SettingsPage.jsx`
  - `ProfilePage.jsx` *(Sprint 1)* : Fiche profil, `Workbench` et fil d'activité.
  - `ReputationPage.jsx` *(Sprint 2)* : Progression des 13 badges et épinglage (max 3).
  - `StaffDashboardPage.jsx` *(Sprint 2)* : KPIs, vélocité, statistiques cadeaux, export CSV, `ReportsTables`, `BadgeQueue` et `StaffIdea`.
  - `CreditsPage.jsx`, `GiftShopPage.jsx`, `MessagesPage.jsx`, `NotificationsPage.jsx`, `TeamSpacePage.jsx`.
- **`components/`** : Composants classés par domaine (`auth/`, `common/`, `comments/`, `credits/` avec `CardPaymentModal.jsx`, `feed/`, `layout/`, `panel/`, `post/` avec `ReportDialog.jsx` et `ReactionButtons.jsx`, `profile/`, `staff/`, `team/`).
- **`utils/`** : `card.js` (validation Luhn), `sound.js` (sons Web Audio Fire/Ice), `fetchAll.js`, `exportCsv.js`, `format.js`, `validation.js`.
- **`i18n/`** : `index.js` et `fr.js` (traduction complète français/anglais).

---

## 3. Application Mobile (`frontend-mobile/lib/`)

Application Flutter 3 (Dart) + Provider :

- **`config/`** : `app_config.dart` (`API_URL` configurable via `--dart-define`), `app_theme.dart` (clair/sombre), `strings.dart` (traductions FR/EN), `categories.dart`, `dev_account.dart`.
- **`services/`** : `api_client.dart` (HTTP + JWT), `bright_ideas_api.dart` (tous les appels REST).
- **`state/`** : `session_controller.dart` (état de session, profil, solde Sparks).
- **`screens/`** : 20 écrans dont `profile_tab.dart`, `member_profile_screen.dart` *(Sprint 1)*, `reputation_screen.dart`, `admin_screen.dart` *(Sprint 2)*, `credits_screen.dart`, `feed_screen.dart`, `post_detail_screen.dart`, `team_space_screen.dart`, etc.
- **`widgets/`** : `report_sheet.dart` *(Sprint 2)*, `card_payment_dialog.dart`, `post_actions_bar.dart` (sons & haptique), `workbench_section.dart`, `edit_profile_sheet.dart`, etc.
