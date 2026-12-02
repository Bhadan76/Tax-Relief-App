# TaxRelief AI (`tax_app`)

Flutter mobile UI implementation of the **TaxRelief gpt.** client project built with **GetX** and **MVC architecture**, cleanly layered for upcoming REST API and push-notification integration.

## Architecture Overview

```text
lib/
├── main.dart                     # App bootstrap & GetMaterialApp setup
└── app/
    ├── core/                     # Shared theme, colors, typography, assets, strings, validators & widgets
    ├── data/
    │   ├── models/               # Typed domain models
    │   ├── providers/            # ApiClient & MockDataProvider (API-ready seam)
    │   └── repositories/         # Repository abstraction per feature domain
    ├── routes/                   # Centralized named route constants & GetPage bindings
    └── modules/                  # Feature MVC modules (bindings / controllers / views / widgets)
        ├── onboarding/           # Splash & Welcome
        ├── auth/                 # Login, Register, Verify Email OTP, Forgot/Reset Password
        ├── main_shell/           # Persistent bottom nav & AI Chat FAB
        ├── home/                 # Dashboard, Trial Card, Quick Prompt & Tax Resources
        ├── notifications/        # Filterable Notification Center & search
        ├── ai_chat/              # AI Tax Hub, Disclaimer, New Chat, Thread, History & Delete modal
        ├── subscription/         # Choose Subscription, Upgrade Plan, Subscription Details & Trial Paywall
        ├── tax_services/         # IRS Contact, IRS Helplines, Nearby Map/Offices, State Agencies, ID.me & Payment Portal
        ├── documents/            # Recent Uploads, Upload/Delete sheets, Categories, Folder PDFs, IRS Forms & PDF Editor
        ├── fax/                  # End-to-end 8-step Send Fax flow, Sending/Sent/Failed states & Fax History/Details
        ├── articles/             # Tax Articles library, Saved filter & Article reader
        ├── profile/              # Account Profile, Edit Profile, Data & Privacy, Delete Account & Account Deleted
        └── support/              # Help & FAQs accordion, Contact Support, Ticket Sent & Legal Reader
```

## Implemented Flows

- **64-screen Figma UI coverage**: Onboarding, Auth & Account Recovery, Dashboard, Notifications, AI Tax Assistant, Subscriptions & Paywalls, Tax Services & Locator, Documents Vault & PDF Editor, Complete Fax Workflow, Articles, Account/Privacy Management, and Help/Support/Legal views.
- **API Integration Ready**: Controllers consume repositories (`AuthRepository`, `HomeRepository`, `NotificationRepository`, `ChatRepository`, `SubscriptionRepository`, `TaxServicesRepository`, `DocumentsRepository`, `ArticlesRepository`, `SupportRepository`), keeping UI decoupled from networking so `MockDataProvider` can be swapped incrementally with live `ApiClient` endpoints.

## Running & Verification

```bash
flutter pub get
flutter analyze
flutter test
```
