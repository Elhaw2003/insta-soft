# Insta Soft

A Flutter mobile app for commercial and financial reporting for retail and service businesses. The UI is fully localized in Arabic with **RTL** layout support.

It targets restaurants, cafés, supermarkets, pharmacies, and retail stores — covering sales, purchases, warehouses, accounting, customers, suppliers, and installments.

---

## App Overview

**Insta Soft** is the mobile client for viewing and following up on Insta Soft Systems reports. After login, the user picks a report group (customers, suppliers, sales, …), opens detailed reports, and can:

- Search and filter by period, name, or code
- View balances, statistics, and detailed profiles
- Share reports via **WhatsApp** or save them as **PDF**

<p align="center">
  <img src="docs/screenshots/03-login.png" width="220" alt="Login" />
  <img src="docs/screenshots/06-home.png" width="220" alt="Home" />
  <img src="docs/screenshots/05-public-services.png" width="220" alt="Public services" />
</p>

---

## Main Features

| Feature | Description |
|---------|-------------|
| **Auth** | Login and secure session storage |
| **Home** | Report groups with search |
| **Customers** | Customer balances, profile, and sharing |
| **Suppliers** | Supplier balances |
| **Sales** | Invoices, net sales, returns, item movement, sessions |
| **Purchases** | Purchase and return reports |
| **Stores** | Inventory, movement, warehouse balances, item reports |
| **Accounts** | Trial balance, journal entries, tax |
| **Installments** | Contracts, due/overdue, profits, guarantors |

<p align="center">
  <img src="docs/screenshots/01-customer-balances-share.png" width="220" alt="Customer balances and report sharing" />
  <img src="docs/screenshots/02-customer-profile.png" width="220" alt="Customer profile" />
  <img src="docs/screenshots/08-whatsapp-picker.png" width="220" alt="WhatsApp number picker" />
</p>

<p align="center">
  <img src="docs/screenshots/04-installment-profit.png" width="220" alt="Profit report" />
  <img src="docs/screenshots/07-guarantor-details.png" width="220" alt="Guarantor details" />
</p>

---

## Architecture

The project is **feature-based**, with clear layers inside each feature:

```
lib/
├── main.dart / app.dart
├── core/                         # Shared across the app
│   ├── di.dart                   # GetIt (Dependency Injection)
│   ├── networking/               # Dio, ApiConsumer, Interceptor, EndPoints
│   ├── errors/                   # Exceptions, Failure, ErrorModel
│   ├── routing/                  # GoRouter
│   ├── theme/ / utilities/
│   ├── helper/                   # Secure storage, SharedPreferences, validation
│   └── shared_widgets/           # Buttons, fields, share bottom sheet, …
└── features/
    ├── auth/
    ├── home/
    ├── customers/
    ├── suppliers/
    ├── sales/
    ├── purchases/
    ├── stores/
    ├── accounts/
    └── installments/
         ├── data/
         │   ├── models/          # JSON models (+ generated .g.dart)
         │   └── repo/            # Interface + Implementation
         └── presentation/
             ├── cubit/           # State management (Bloc/Cubit)
             └── view/            # Screens + widgets
```

### Data Flow

```text
UI (Screen / Widget)
        │
        ▼
   Cubit / State          ← flutter_bloc
        │
        ▼
   Repository             ← dartz (Either<Failure, T>)
        │
        ▼
   ApiConsumer (Dio)      ← Auth interceptor + network check
        │
        ▼
      Backend API
```

### Design Principles

1. **Layer separation** — UI never calls the API directly; flow is Cubit → Repo.
2. **Dependency Injection** — registered in `lib/core/di.dart` via `GetIt` (`sl`).
3. **Unified errors** — Dio responses map to `Failure` / server messages as returned.
4. **RTL by default** — `Directionality` in `App` for all screens.
5. **Shared report sharing** — `ReportShareBottomSheet` + per-module helpers (WhatsApp / PDF).

---

## Tech Stack

| Package | Usage |
|---------|--------|
| Flutter + Dart | UI and app logic |
| flutter_bloc | State management (Cubit) |
| get_it | Dependency injection |
| dio | Networking |
| go_router | Navigation |
| dartz | `Either` for success/failure |
| flutter_secure_storage | Session token |
| shared_preferences | Local data cache |
| flutter_screenutil | Responsive UI |
| pdf + printing | PDF report export |
| url_launcher | Open WhatsApp |
| json_serializable | API models |
| shimmer / fl_chart | Loading and charts |

---

## Getting Started

### Requirements

- Flutter SDK (compatible with `sdk: ^3.12.1` in `pubspec.yaml`)
- Android / iOS device or emulator

### Commands

```bash
flutter pub get
flutter run
```

Generate model files after changing JSON annotations:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Screenshots

| Screen | File |
|--------|------|
| Login | [`docs/screenshots/03-login.png`](docs/screenshots/03-login.png) |
| Home | [`docs/screenshots/06-home.png`](docs/screenshots/06-home.png) |
| Public services | [`docs/screenshots/05-public-services.png`](docs/screenshots/05-public-services.png) |
| Customer balances + share | [`docs/screenshots/01-customer-balances-share.png`](docs/screenshots/01-customer-balances-share.png) |
| WhatsApp number picker | [`docs/screenshots/08-whatsapp-picker.png`](docs/screenshots/08-whatsapp-picker.png) |
| Customer profile | [`docs/screenshots/02-customer-profile.png`](docs/screenshots/02-customer-profile.png) |
| Profit report | [`docs/screenshots/04-installment-profit.png`](docs/screenshots/04-installment-profit.png) |
| Guarantor details | [`docs/screenshots/07-guarantor-details.png`](docs/screenshots/07-guarantor-details.png) |

---

© Insta Soft Systems
