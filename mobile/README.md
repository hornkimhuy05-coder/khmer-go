# KhmerGo Mobile App

Flutter mobile application for the KhmerGo travel platform — explore Cambodia's destinations on the go.

## Tech Stack

- **Framework**: Flutter 3.x
- **State Management**: Provider
- **Navigation**: GoRouter
- **HTTP Client**: http
- **Local Storage**: SharedPreferences
- **Environment**: flutter_dotenv

## Architecture

Clean Architecture with feature-based modular organization:

```
lib/
├── core/           # Shared infrastructure (network, theme, constants, DI)
├── features/       # Feature modules (auth, home, booking, profile, explore)
│   └── feature/
│       ├── data/       # Models, datasources, repository implementations
│       ├── domain/     # Entities, repository contracts, use cases
│       └── presentation/ # Screens, widgets, providers
└── shared/         # Shared UI components
```

## Getting Started

```bash
# Install dependencies
flutter pub get

# Copy environment file
cp .env.example .env

# Run the app
flutter run
```

## Features

- 🔐 Authentication (Login / Register)
- 🏠 Home with featured destinations
- 🔍 Explore Cambodia destinations
- 📅 Booking management
- 👤 User profile
