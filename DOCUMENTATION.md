# TaxRelief AI (`tax_app`) — Project Engineering Log & Documentation

> **Maintenance Rule:** Update this file at the end of every completed feature, bugfix batch, or integration milestone so anyone reviewing the repository (instructors, teammates, or future contributors) can trace what was built, how architecture decisions evolved, and what comes next. Keep entries concise and milestone-based rather than logging trivial one-line edits.

---

## 1. Architecture & Tech Stack Summary

- **Framework:** Flutter (Material 3)
- **State Management & Routing:** GetX (`get: ^4.7.3`) using centralized routes (`lib/app/routes/app_routes.dart`, `lib/app/routes/app_pages.dart`)
- **Pattern:** Modular **MVC** (`bindings/`, `controllers/`, `views/`, `widgets/`) backed by repository & provider layers (`lib/app/data/`)
- **Verification Scope:** UI-only milestone using typed mock fixtures (`MockDataProvider`) behind repository abstractions ready for `ApiClient` integration.

### Key Directories

| Path | Responsibility |
| --- | --- |
| `lib/main.dart` | Application entry point and `GetMaterialApp` configuration |
| `lib/app/core/` | Theme, colors, typography (`google_fonts`), dimensions, strings, assets (`flutter_svg`), validators, and shared UI widgets |
| `lib/app/data/models/` | Typed immutable domain models across chat, documents, fax, notifications, articles, subscriptions, support, tax services, and user profile |
| `lib/app/data/providers/` | `ApiClient` (GetConnect base client with auth header modifier) and `MockDataProvider` |
| `lib/app/data/repositories/` | Domain repositories decoupling controllers from data sources (`Auth`, `Home`, `Notifications`, `Chat`, `Subscription`, `TaxServices`, `Documents`, `Articles`, `Support`) |
| `lib/app/modules/` | 13 feature MVC modules (`onboarding`, `auth`, `main_shell`, `home`, `notifications`, `ai_chat`, `subscription`, `tax_services`, `documents`, `fax`, `articles`, `profile`, `support`) |
| `test/widget_test.dart` | Automated widget, narrow-viewport (`360x780`), and GetX navigation lifecycle tests |

---

## 2. Chronological Development Log

### Phase 1 — Project Setup, Design System & Data Layer
- **Goal:** Establish a clean, scalable GetX + MVC foundation ready for UI buildout and later REST API integration.
- **Completed:**
  - Created Flutter project `tax_app` with `get`, `flutter_svg`, `google_fonts`, and asset bundles under `assets/images/` and `assets/icons/`.
  - Implemented design tokens in `app_colors.dart`, `app_dimensions.dart`, `app_text_styles.dart`, `app_theme.dart`, `app_strings.dart`, and `app_assets.dart`.
  - Built shared UI components: `EtherealScaffold`, `PrimaryPillButton`, `RoundedInputField`, `AppBackButton`, and `TaxBottomNavBar`.
  - Built `ApiClient`, `MockDataProvider`, domain models, and repository interfaces so UI views never couple directly to HTTP or fixture internals.

---

### Phase 2 — Primary User Flows & Feature Modules
- **Goal:** Implement core screens across onboarding, authentication, dashboard, services, documents, fax, AI assistant, and account management.
- **Completed:**
  - **Onboarding & Auth:** `SplashView`, `WelcomeView`, `LoginView`, `RegisterView`, `VerifyEmailView`, `ForgotPasswordEmailView`, `ForgotPasswordOtpView`, `ResetPasswordView`, `OtpInputRow`, and `PasswordChangedDialog`.
  - **Main Shell & Home:** `MainShellView` (4-tab persistent navigation with centered AI Chat FAB), `HomeView` (`FreeTrialCard`, `TaxPromptBox`, `RecentActivityTile`, `TaxResourceCard`), and `NotificationsView` (category filtering + search).
  - **AI Tax Assistant:** `AiChatHubView`, `AiDisclaimerView`, `AiChatNewView`, `AiChatConversationView`, `AiChatHistoryView`, and `OutOfCreditsDialog`.
  - **Subscriptions & Tax Services:** `ChooseSubscriptionView`, `UpgradePlanView`, `SubscriptionDetailsView`, `TrialExpiredPaywallView`, `TaxServicesView`, `IrsContactView`, `NearbyIrsOfficesView`, `FindIrsOfficesView`, `IrsOfficeDetailsView`, `StateTaxAgencySelectView`, `StateAgencyDetailsView`, `IdmeAccountView`, and `IrsPaymentPortalView`.
  - **Documents & Complete Fax Workflow:** `DocumentsView`, `DocumentCategoriesView`, `FolderPdfsView`, `IrsFormsBrowseView`, `IrsFormDetailsView`, `PdfEditorView`, `SendFaxView`, `FaxSelectDocumentView`, `FaxPreviewEditView`, `FaxAddDetailsView`, `FaxSendingView`, `FaxSentView`, `FaxFailedRetryView`, `FaxHistoryView`, and `FaxDetailsView`.
  - **Articles, Profile & Help:** `ArticlesView`, `ArticleDetailsView`, `ProfileView`, `EditProfileView`, `DataPrivacyView`, `DeleteAccountView`, and `HelpFaqsView`.

---

### Phase 3 — Secondary Modals, Legal Screens & Route Completion
- **Goal:** Complete all remaining screens and modal dialogs and connect every interactive button without placeholder screens.
- **Completed:**
  - Added and wired `AccountDeletedView` (`DeleteAccountView` confirmation target).
  - Added and wired `ContactSupportView`, `SupportRequestSentView`, and `LegalDocumentView` (`.terms()` / `.privacy()`).
  - Added `IrsHelplinesView` and linked it from `IrsContactView`.
  - Added `DeleteChatDialog` (wired into `AiChatHistoryView`) and `UploadDocumentSheet` / `UploadSuccessSheet` / `DeleteDocumentSheet` (wired into `DocumentsView`, `FolderPdfsView`, and `DocumentsController`).
  - Wired access paths to `TrialExpiredPaywallView` from subscription notifications (`NotificationsView`) and `SubscriptionDetailsView` (`Preview Trial Expired Paywall`).

---

### Phase 4 — Runtime Stability, GetX Lifecycle & Narrow-Screen (`360dp`) Audit
- **Goal:** Fix real-device crashes and layout overflows discovered during device testing.
- **Root Causes & Fixes:**
  - **GetX `TextEditingController` disposal & `_dependents.isEmpty` assertion:** Moved form keys, `TextEditingController`s, and `TapGestureRecognizer`s out of shared `AuthController` into per-screen `StatefulWidget` states (`LoginView`, `RegisterView`, `ForgotPasswordEmailView`, `ResetPasswordView`) so Flutter disposes them safely after route transitions finish; made `AuthController` `permanent: true` in `AuthBinding` and cancelled OTP countdown timers on route progression.
  - Applied local `StatefulWidget` ownership to `DeleteAccountView`, `TaxPromptBox`, `AiComposerBar`, and `_DocumentTextPromptDialog` (for annotation & rename dialogs in `DocumentsController`).
  - Added `fenix: true` across shared module bindings (`AiChatBinding`, `FaxBinding`, `ProfileBinding`, `SupportBinding`, `DocumentsBinding`, `TaxServicesBinding`).
  - **Responsive `360dp` overflow fixes:** Adjusted flex proportions and `FittedBox` / `Expanded` constraints in `TaxBottomNavBar`, fixed dash gap math in `OtpInputRow` (`45px` subtraction + `26dp` lower clamp), switched `AiChatHubView` feature cards grid to `mainAxisExtent: 146`, and protected button/metadata rows in `FreeTrialCard`, `HomeView`, `DocumentsView`, `DocumentSegmentToggle`, `SubscriptionPlanCard`, `TrialExpiredPaywallView`, `FaxDetailsView`, `FaxMetadataRow`, `StateAgencyDetailsView`, `IrsFormDetailsView`, `IrsOfficeDetailsView`, and `WelcomeView`.
  - Added `360x780` overflow tests and `Get.offNamed` / `Get.offAllNamed` transition tests in `test/widget_test.dart`.

---

### Phase 5 — Submission Cleanup & Documentation (`2026-11-29`)
- **Goal:** Prepare a clean, reviewer-ready repository before submission.
- **Completed:**
  - Deleted unused placeholder module `pending_modules/` (`PendingFigmaModuleView`) and removed dead route/method references (`Routes.pendingFeature`, `openPendingProfileItem`, `pendingScreenLabel`).
  - Cleaned internal node identifiers, temporary hook notes, and redundant inline comments while keeping concise Dart docstrings intact.
  - Updated `README.md` with project structure, MVC overview, and verification instructions.
  - Created this `DOCUMENTATION.md` engineering log.
  - Verified codebase with `dart format`, `analyze_files` (`No errors`), and `flutter test` (`+15: All tests passed!`).

---

## 3. Planned Next Phases

### Phase 6 — Live REST API Integration *(Upcoming)*
- Configure `ApiClient.baseApiUrl` and authentication bearer token persistence.
- Replace mock branches in `AuthRepository`, `HomeRepository`, `ChatRepository`, `DocumentsRepository`, `SubscriptionRepository`, `TaxServicesRepository`, `ArticlesRepository`, and `SupportRepository` with real network requests, error mapping, and loading/retry states.

### Phase 7 — Push & Local Notification System *(Upcoming)*
- Connect Firebase Cloud Messaging / local notifications and sync unread badge counts in `NotificationsController` and `MainShellController`.

---

## 4. Template for Future Updates

Copy and append the snippet below whenever a new feature, API endpoint, or bugfix milestone is finished:

```markdown
### Phase X — <Short Feature or Fix Title> (`YYYY-MM-DD`)
- **Goal:** <Why this change was made>
- **Completed:**
  - <Key changes, files, endpoints, or fixes>
- **Verification:** `flutter analyze` (No errors), `flutter test` (All tests passed)
```
