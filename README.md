# KhmerGo 🇰🇭

**KhmerGo** is a travel and tourism platform for Cambodia — helping travelers discover, book, and enjoy Cambodia's beautiful destinations.

## Tech Stack

| Component | Technology |
|-----------|-----------|
| 📱 Mobile App | Flutter (iOS & Android) |
| 🖥️ Admin Dashboard | Flutter Web |
| ⚙️ Backend API | Node.js + Express |
| 🗄️ Database | MySQL 8.0 |
| 🐳 Infrastructure | Docker Compose |

## Project Structure

```
khmer-go/
├── mobile/       # Flutter mobile app (iOS & Android)
├── admin/        # Flutter web admin dashboard
├── backend/      # Node.js + Express REST API
├── database/     # MySQL schema, migrations, and seed data
├── .gitignore
├── docker-compose.yml
└── README.md
```

## Getting Started

### Prerequisites

- Flutter SDK 3.x
- Node.js 18+
- MySQL 8.0
- Docker & Docker Compose (optional)

---

### 🗄️ Database Setup

```bash
cd database

# Option 1: Run full schema
mysql -u root -p < schema.sql

# Option 2: Run migrations in order
mysql -u root -p khmergo < migrations/001_create_users_table.sql
# ... (see database/README.md for full instructions)

# Load sample data
mysql -u root -p khmergo < seeds/seed_users.sql
mysql -u root -p khmergo < seeds/seed_destinations.sql
```

---

### ⚙️ Backend Setup

```bash
cd backend

# Install dependencies
npm install

# Configure environment
cp .env.example .env
# Edit .env with your database credentials

# Start development server
npm run dev
# API runs on http://localhost:3000
```

---

### 📱 Mobile App Setup

```bash
cd mobile

# Install Flutter dependencies
flutter pub get

# Run on device/emulator
flutter run
```

---

### 🖥️ Admin Dashboard Setup

```bash
cd admin

# Install Flutter dependencies
flutter pub get

# Run on web
flutter run -d chrome
# Dashboard at http://localhost:8080
```

---

### 🐳 Docker Setup (Optional)

```bash
# Start backend + MySQL with Docker Compose
docker-compose up -d
```

## Architecture

### Mobile & Admin (Flutter)
Clean Architecture with feature-based modules:
- **data**: Models, remote datasources, repository implementations
- **domain**: Entities, repository contracts, use cases
- **presentation**: Screens, widgets, state management (Provider)

### Backend (Node.js)
Layered architecture:
- **routes** → **controllers** → **services** → **repositories** → MySQL

### Database
- Normalized MySQL schema with foreign key relationships
- 5 core tables: users, destinations, bookings, reviews, payments

## License

MIT License — see [LICENSE](LICENSE)
