# TaxRelief AI

TaxRelief AI is a Flutter application for exploring tax resources and managing common tax-related tasks. The app uses GetX for state management, dependency registration, and named navigation.

## Features

- **Onboarding and authentication** — splash, welcome, sign-in, registration, email verification, and password recovery.
- **Home and navigation** — dashboard, tax resources, recent activity, and the main navigation shell.
- **Tax services** — IRS contact information, office discovery, state tax agencies, ID.me guidance, payment portals, and helplines.
- **Documents and fax** — document browsing, IRS forms, PDF editing, fax preparation, sending status, and fax history.
- **AI chat and articles** — tax chat flows, chat history, and a tax article library.
- **Account and support** — profile management, privacy, subscriptions, notifications, FAQs, contact support, and legal information.

## Architecture

Application code is grouped into shared infrastructure and feature folders. Existing files are placed in the following structure; folders that do not contain current code are intentionally omitted.

```text
lib/
├── main.dart
├── app/
│   └── routes/
│       ├── app_pages.dart
│       └── app_routes.dart
├── core/
│   ├── constants/
│   ├── network/
│   │   └── api_client.dart
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── data/
│   └── datasources/
│       └── mock_data_provider.dart
└── features/
    ├── ai_chat/
    ├── articles/
    ├── authentication/
    ├── documents/
    ├── fax/
    ├── home/
    ├── main_shell/
    ├── notifications/
    ├── onboarding/
    ├── profile/
    ├── subscription/
    ├── support/
    └── tax_services/
```

### Feature folders

Feature presentation code is organized under `features/<feature>/presentation/`, with existing controllers, GetX bindings, pages, and reusable widgets where applicable.

Feature-specific data models and repository implementations currently exist for:

- `ai_chat`
- `articles`
- `authentication`
- `documents`
- `home`
- `notifications`
- `subscription`
- `support`
- `tax_services`

The `fax`, `main_shell`, `onboarding`, and `profile` features currently contain presentation code without their own data folders. Some features use repositories or models owned by another feature; those implementations remain shared rather than duplicated.

### Architecture notes

- `core/` contains shared constants, network configuration, theme, utilities, and widgets.
- `data/datasources/mock_data_provider.dart` is shared by the existing feature repositories.
- `app/routes/` contains the named route definitions and GetX page registry. `main.dart` configures the root `GetMaterialApp`.
- GetX controllers and bindings remain in each feature's presentation layer.
- The project has feature-oriented data and presentation folders, but does not currently contain domain entities, repository contracts, or use cases. This structure therefore documents the existing code organization rather than claiming a complete domain-layer implementation of Clean Architecture.

## Getting started

Use a Flutter SDK with a Dart SDK compatible with the constraint in `pubspec.yaml` (`^3.11.4`).

Fetch dependencies:

```bash
flutter pub get
```

Run the app on a connected device or simulator:

```bash
flutter run
```

## Verification

Analyze the project:

```bash
flutter analyze
```

Run the test suite:

```bash
flutter test
```
