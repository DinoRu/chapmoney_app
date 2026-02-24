# 💸 Chapmoney

**Application de transfert d'argent entre la Russie et les zones CFA (XOF / XAF)**

Chapmoney permet aux utilisateurs d'envoyer de l'argent depuis la Russie vers les pays d'Afrique de l'Ouest (XOF) et d'Afrique Centrale (XAF) de manière rapide, sécurisée et transparente.

---

## 🏗️ Architecture

Le projet repose sur trois composants principaux :

```
chapmoney/
├── mobile/          # Application Flutter (iOS & Android)
├── backend/         # API REST — FastAPI + PostgreSQL
└── admin/           # Dashboard d'administration — Next.js
```

| Composant | Stack | Rôle |
|-----------|-------|------|
| **Mobile** | Flutter · Dart · BLoC | Interface utilisateur, envoi de transferts, suivi en temps réel |
| **Backend** | FastAPI · SQLAlchemy 2.0 · PostgreSQL | 81 endpoints REST, WebSocket, auth JWT, RBAC |
| **Admin** | Next.js · React · TypeScript | Gestion des transactions, utilisateurs, taux et frais |

---

## ✨ Fonctionnalités

### Application mobile

- **Transfert d'argent** — Prévisualisation complète (frais, taux, montant reçu) avant confirmation
- **Suivi en temps réel** — WebSocket avec mises à jour instantanées du statut des transactions
- **Historique des transactions** — Liste filtrable avec statuts colorés et rafraîchissement automatique
- **Multi-devises** — Conversion RUB → XOF / XAF avec taux en temps réel
- **Multi-pays** — Sélection du pays de réception avec persistance du choix
- **Multilingue** — Français, English, Русский (i18n complète)
- **Authentification** — Inscription, connexion, réinitialisation de mot de passe par email
- **Formatage téléphone** — Support multi-pays avec masques dynamiques

### Backend API

- **81 endpoints REST** organisés par domaine (transactions, utilisateurs, devises, frais, taux…)
- **Architecture asynchrone** — AsyncSession + SQLAlchemy 2.0
- **Authentification JWT** — Access token + refresh token
- **RBAC** — Contrôle d'accès par rôle (admin, agent, utilisateur)
- **WebSocket** — Notifications temps réel avec ping/pong heartbeat et reconnexion automatique
- **Système de frais** — Calcul dynamique par palier, devise et méthode de paiement
- **Gestion des taux de change** — Mise à jour manuelle ou automatique
- **Envoi d'emails** — Resend pour la réinitialisation de mot de passe

### Dashboard admin

- **Gestion des transactions** — Visualisation, changement de statut, filtrage
- **Gestion des utilisateurs** — Liste, détails, activation/désactivation
- **Configuration** — Taux de change, frais, pays, devises, méthodes de paiement
- **Notifications temps réel** — Déclenchement WebSocket vers le mobile lors des changements de statut

---

## 📱 Application mobile

### Stack technique

| Technologie | Usage |
|-------------|-------|
| Flutter 3.x | Framework UI cross-platform |
| Dart 3.x | Langage |
| flutter_bloc | State management (BLoC pattern) |
| get_it | Injection de dépendances |
| dio | Client HTTP |
| web_socket_channel | WebSocket client |
| shared_preferences | Stockage local |
| flutter_screenutil | Responsive design |
| google_fonts | Typographie |
| intl / flutter_localizations | Internationalisation |

### Architecture

```
lib/
├── core/
│   ├── config/          # Constantes, thème, routes
│   ├── services/        # TransactionWsService, EventBus
│   └── utils/           # Helpers, formatters, validators
├── data/
│   ├── models/          # Modèles de données (freezed)
│   ├── providers/       # Sources de données (API, local)
│   └── repositories/    # Couche abstraction données
├── presentation/
│   ├── blocs/           # AuthBloc, TransferBloc, HistoryBloc…
│   ├── pages/           # Écrans de l'application
│   └── widgets/         # Composants réutilisables
└── service_locator.dart # Configuration get_it
```

### Cycle de vie d'un transfert

```
Prévisualisation → Confirmation → Dépôt des fonds → En cours → Complété
     (preview)      (confirm)    (FUNDS_DEPOSITED)  (IN_PROGRESS)  (COMPLETED)
```

La transaction n'est créée en base qu'à la confirmation du dépôt, évitant la pollution de la base avec des transactions abandonnées.

### WebSocket — Temps réel

Le `TransactionWsService` se connecte automatiquement après login et au redémarrage de l'app :

```dart
// Connexion automatique dans AuthBloc
void _connectWebSocket() {
  getIt<TransactionWsService>().connect();
}
```

Fonctionnalités : reconnexion automatique avec backoff exponentiel, heartbeat ping/pong, stream `onStatusChanged` écouté par les BLoCs.

### Lancer l'app mobile

```bash
cd mobile
flutter pub get
flutter run
```

Variables d'environnement (dans le service locator) :

```dart
// Android emulator
baseUrl: 'http://10.0.2.2:8000/api/v1'
wsUrl:   'ws://10.0.2.2:8000/api/v1'

// iOS simulator
baseUrl: 'http://localhost:8000/api/v1'
wsUrl:   'ws://localhost:8000/api/v1'

// Production
baseUrl: 'https://api.chapmoney.com/api/v1'
wsUrl:   'wss://api.chapmoney.com/api/v1'
```

---

## ⚙️ Backend API

### Stack technique

| Technologie | Usage |
|-------------|-------|
| Python 3.11+ | Langage |
| FastAPI | Framework web asynchrone |
| SQLAlchemy 2.0 | ORM (AsyncSession) |
| PostgreSQL | Base de données |
| Alembic | Migrations |
| Pydantic v2 | Validation des données |
| python-jose | JWT (access + refresh tokens) |
| Resend | Service d'envoi d'emails |
| uvicorn | Serveur ASGI |

### Structure du projet

```
backend/
├── src/
│   ├── api/
│   │   └── endpoints/v1/     # 81 endpoints organisés par domaine
│   │       ├── transaction.py
│   │       ├── admin_transactions.py
│   │       ├── ws_routes.py
│   │       ├── user.py
│   │       ├── currency.py
│   │       ├── fees.py
│   │       └── ...
│   ├── core/
│   │   ├── config.py         # Variables d'environnement
│   │   ├── security.py       # JWT, hashing
│   │   └── websocket_manager.py
│   ├── db/
│   │   ├── database.py       # AsyncSession factory
│   │   └── models/           # Modèles SQLAlchemy
│   ├── schemas/              # Schémas Pydantic
│   └── main.py               # Point d'entrée FastAPI
├── alembic/                  # Migrations
├── requirements.txt
├── Dockerfile
└── .env
```

### Endpoints principaux

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| `POST` | `/api/v1/users/register` | Inscription |
| `POST` | `/api/v1/users/login` | Connexion → JWT |
| `POST` | `/api/v1/users/reset-password` | Réinitialisation par email |
| `GET` | `/api/v1/transactions` | Historique utilisateur |
| `POST` | `/api/v1/transactions` | Créer une transaction |
| `PATCH` | `/api/v1/admin/transactions/{id}/status` | Changer le statut (admin) |
| `WS` | `/api/v1/ws/transactions` | WebSocket temps réel |
| `GET` | `/api/v1/exchange-rates` | Taux de change |
| `GET` | `/api/v1/fees/calculate` | Calcul des frais |
| `GET` | `/api/v1/country` | Liste des pays |
| `GET` | `/api/v1/currency` | Liste des devises |

### Statuts de transaction

```
FUNDS_DEPOSITED → IN_PROGRESS → COMPLETED
                              → CANCELLED
              → EXPIRED (timer 15 min)
```

### Lancer le backend

```bash
cd backend

# Créer l'environnement
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Configurer la base de données
cp .env.example .env
# Éditer .env avec vos variables

# Migrations
alembic upgrade head

# Lancer le serveur
uvicorn src.main:app --reload --host 0.0.0.0 --port 8000
```

Variables d'environnement (`.env`) :

```env
DATABASE_URL=postgresql+asyncpg://user:password@localhost:5432/chapmoney
SECRET_KEY=your-secret-key
RESEND_API_KEY=re_xxxxx
ALLOWED_ORIGINS=*
```

---

## 🖥️ Dashboard admin

### Stack technique

| Technologie | Usage |
|-------------|-------|
| Next.js 14 | Framework React |
| TypeScript | Langage |
| Tailwind CSS | Styling |

### Fonctionnalités

- Vue d'ensemble des transactions avec filtres par statut, date, montant
- Changement de statut des transactions avec notification WebSocket vers le mobile
- Gestion des utilisateurs (liste, détails, permissions)
- Configuration des taux de change et des frais
- Interface responsive

---

## 🐳 Déploiement

### Docker Compose

```yaml
version: "3.8"

services:
  backend:
    build: ./backend
    ports:
      - "8000:8000"
    env_file: ./backend/.env
    depends_on:
      - db

  db:
    image: postgres:15
    environment:
      POSTGRES_DB: chapmoney
      POSTGRES_USER: chapmoney
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes:
      - pgdata:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  admin:
    build: ./admin
    ports:
      - "3000:3000"
    environment:
      NEXT_PUBLIC_API_URL: http://backend:8000/api/v1

volumes:
  pgdata:
```

### Nginx (reverse proxy)

```nginx
server {
    listen 443 ssl;
    server_name api.chapmoney.com;

    # API REST
    location /api/ {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # WebSocket
    location /api/v1/ws/ {
        proxy_pass http://127.0.0.1:8000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_read_timeout 86400;
    }
}
```

### Déploiement rapide

```bash
# Sur le VPS
git pull origin main
docker compose up -d --build

# Migrations
docker compose exec backend alembic upgrade head
```

---

## 🌍 Internationalisation

L'application supporte trois langues avec basculement dynamique :

| Langue | Code | Couverture |
|--------|------|------------|
| 🇫🇷 Français | `fr` | 100% (langue par défaut) |
| 🇬🇧 English | `en` | 100% |
| 🇷🇺 Русский | `ru` | 100% |

Les fichiers de traduction sont dans `mobile/lib/l10n/`.

---

## 🔐 Sécurité

- **JWT** — Access token (30 min) + Refresh token (7 jours)
- **RBAC** — Rôles admin, agent, utilisateur avec permissions granulaires
- **Hachage** — Mots de passe hashés avec bcrypt
- **CORS** — Configuration stricte en production
- **WebSocket auth** — Token JWT requis à la connexion
- **Rate limiting** — Protection contre les abus (à configurer en production)

---

## 📊 Flux de données

```
┌──────────────┐     REST / WS      ┌──────────────┐      SQL       ┌────────────┐
│  Flutter App  │ ◄──────────────► │  FastAPI      │ ◄────────────► │ PostgreSQL │
└──────────────┘                    └──────────────┘                 └────────────┘
                                          ▲
                                          │ REST
                                          ▼
                                   ┌──────────────┐
                                   │  Next.js      │
                                   │  Admin Panel  │
                                   └──────────────┘
```

1. L'utilisateur crée un transfert via l'app Flutter
2. Le backend valide, calcule les frais et crée la transaction
3. L'admin change le statut via le dashboard Next.js
4. Le backend envoie une notification WebSocket au mobile
5. L'app met à jour l'interface en temps réel

---

## 🛠️ Développement

### Prérequis

- Flutter 3.x + Dart 3.x
- Python 3.11+
- PostgreSQL 15+
- Node.js 18+ (pour le dashboard admin)
- Docker & Docker Compose (pour le déploiement)

### Commandes utiles

```bash
# Mobile — générer les fichiers (freezed, json_serializable)
cd mobile && dart run build_runner build --delete-conflicting-outputs

# Backend — créer une migration
cd backend && alembic revision --autogenerate -m "description"

# Backend — appliquer les migrations
cd backend && alembic upgrade head

# Docker — tout relancer
docker compose down && docker compose up -d --build
```

---

## 📄 Licence

Projet privé — Tous droits réservés © 2025 Chapmoney