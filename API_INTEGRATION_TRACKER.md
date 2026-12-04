# User API Integration Tracker

## Scope and status key

This tracker covers the 73 non-admin, non-webhook request variants in the supplied Postman collection (71 distinct method/path pairs). Admin login and server-to-server webhooks are excluded. The collection has no saved response examples, and the base URL was previously unreachable.

The Postman request fields are the request-model contract. The project currently injects repositories directly into GetX controllers, so a separate use-case class is not applicable without adding a parallel layer. Each entry records data-source/service, repository, controller/screen, response-model, and test status. `Wired` means the request is present; it does not mean end-to-end behavior is complete. Response mappings remain unverified without backend examples.

The mocked-Dio request-contract tests currently pass for the tested document/forms operations, tax, fax, articles, notifications, support, and content request layers. A separate mocked-adapter test verifies that concurrent unauthorized requests share one token refresh. These tests verify request shapes and refresh coordination only, not server response mappings or end-to-end UI behavior.

## Authentication (10)

- [ ] `POST /auth/register` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/verify-email` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/resend-otp` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/login` (user) — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/refresh` — request handled by shared client; concurrent-refresh test passed; response mapping unverified.
- [ ] `POST /auth/logout` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /auth/forgot-password` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/verify-reset-otp` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/reset-password` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /auth/change-password` — request/repository/controller/UI wired; response mapping unverified; test pending.

## Profile (10)

- [ ] `GET /users/me` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `PATCH /users/me` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `PATCH /users/me/privacy` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `PATCH /users/me/notification-settings` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /users/me/accept-ai-disclaimer` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /users/me/export` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /users/me/device-token` — request/repository wired; no token provider/controller flow; response mapping unverified; test pending.
- [ ] `DELETE /users/me/chats` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `DELETE /users/me/documents` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `DELETE /users/me` — request/repository/controller wired; response mapping unverified; test pending.

## Home (1)

- [ ] `GET /home` — request/repository/controller/screen wired; response mapping unverified; test pending.

## Plans and subscription (5)

- [ ] `GET /plans` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `GET /subscription` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /subscription/dev-activate` — request/repository/controller present and gated; response mapping unverified; test pending.
- [ ] `POST /subscription/dev-cancel` — request/repository/controller present and gated; response mapping unverified; test pending.
- [ ] `POST /subscription/restore` — request/repository/controller wired; response mapping unverified; test pending.

## AI chat (13)

- [ ] `GET /chats/suggestions` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `GET /chats` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats` (new conversation) — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats` (new conversation with attachment) — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `GET /chats/{chatId}` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats/{chatId}/messages` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats/{chatId}/messages` (with attachment) — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats/{chatId}/messages/{messageId}/retry` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `POST /chats/{chatId}/messages/{messageId}/feedback` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `PATCH /chats/{chatId}` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `DELETE /chats/{chatId}` — request/repository/controller/UI wired; response mapping unverified; test pending.
- [ ] `GET /chats/delete-older/preview` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `POST /chats/delete-older` — request/repository/controller wired; response mapping unverified; test pending.

## Tax services (5)

- [ ] `GET /tax/irs` — data source/repository/controller request wired; screen mapping pending; response model unverified; request test passed.
- [ ] `GET /tax/states` — data source/repository/controller request wired; screen mapping pending; response model unverified; request test passed.
- [ ] `GET /tax/states/{stateCode}` — data source/repository/controller method wired; screen mapping pending; response model unverified; request test passed.
- [ ] `GET /tax/offices` — data source/repository/controller request wired; location permission and coordinates wired; office UI mapping pending; response model unverified; request test passed.
- [ ] `GET /tax/offices/{officeId}` — data source/repository/controller method wired; screen mapping pending; response model unverified; request test passed.

## Documents (8)

- [ ] `GET /documents/categories` — request/repository/controller wired; response mapping unverified; request test pending.
- [ ] `GET /documents` — request/repository/controller wired; response mapping unverified; request test passed.
- [ ] `POST /documents` — request/repository/controller wired; response mapping unverified; request test passed.
- [ ] `GET /documents/{documentId}` — data source/repository/controller wired for preview; response model and request test pending.
- [ ] `PATCH /documents/{documentId}` — request/repository/controller rename wired; move UI not wired; response mapping unverified; request test passed.
- [ ] `PUT /documents/{documentId}/file` — data source/repository method present; editor output/controller wiring pending; response model unverified; request test passed.
- [ ] `GET /documents/{documentId}/url` — request/repository/controller wired; response mapping unverified; test pending.
- [ ] `DELETE /documents/{documentId}` — request/repository/controller wired; response mapping unverified; test pending.

## IRS forms (3)

- [ ] `GET /forms` — request/repository/controller wired; response mapping unverified; request test passed.
- [ ] `GET /forms/{formId}` — data source/repository/controller wired; details mapping and request test pending; response model unverified.
- [ ] `POST /forms/{formId}/save` — data source/repository/controller action wired; response model unverified; request test passed.

## Fax (4)

- [ ] `POST /faxes` — data source/repository/controller wired; live document selection still blocked by document response mapping; response model unverified; request test passed.
- [ ] `GET /faxes` — data source/repository/controller request wired; history mapping pending; response model unverified; request test passed.
- [ ] `GET /faxes/{faxId}` — data source/repository/controller request wired; detail mapping pending; response model unverified; request test passed.
- [ ] `POST /faxes/{faxId}/retry` — data source/repository/controller method wired; live retry is blocked until fax history maps; response model unverified; request test passed.

## Articles (4)

- [ ] `GET /articles/categories` — data source/repository/controller request wired; category mapping pending; response model unverified; request test passed.
- [ ] `GET /articles` — data source/repository/controller request wired; article mapping pending; response model unverified; request test passed.
- [ ] `GET /articles/{articleId}` — data source/repository/controller request wired; detail mapping pending; response model unverified; request test passed.
- [ ] `POST /articles/{articleId}/save` — data source/repository/controller action wired; cannot reach from live list until its response maps; response model unverified; request test passed.

## Notifications (3)

- [ ] `GET /notifications` — data source/repository/controller request wired; list mapping pending; response model unverified; request test passed.
- [ ] `PATCH /notifications/{notificationId}/read` — data source/repository/controller action wired; live item IDs await list mapping; response model unverified; request test passed.
- [ ] `POST /notifications/read-all` — data source/repository/controller action wired; response model unverified; request test passed.

## Help and content (7)

- [ ] `GET /faqs/categories` — data source/repository/controller request wired; category mapping pending; response model unverified; request test passed.
- [ ] `GET /faqs` — data source/repository/controller request wired; FAQ mapping pending; response model unverified; request test passed.
- [ ] `GET /support/topics` — data source/repository/controller request wired; topic mapping pending; response model unverified; request test passed.
- [ ] `POST /support/tickets` — data source/repository/controller wired; selected support topic contract still unverified; response model unverified; request test passed.
- [ ] `GET /content/terms` — data source/repository/terms screen request wired; response model unverified; request test passed.
- [ ] `GET /content/privacy` — data source/repository/privacy screen request wired; response model unverified; request test passed.
- [ ] `GET /content/ai-disclaimer` — data source/repository/controller and AI disclaimer screen wired; response model unverified; request test passed.

## Verification checkpoint

- `flutter pub get`: passed; no dependency upgrades were requested or applied.
- Focused mocked tests: 12 passed, including request contracts and concurrent token refresh.
- `flutter analyze`: passed with no issues.
- `dart format lib/`: passed; 152 files checked, no formatting changes required.
- Full `flutter test`: 22 passed; 5 existing widget tests still fail (MainShell tabs, Tax Services flows, Articles/Profile/FAQs, narrow MainShell layout, and auth route transitions). These match the previously recorded widget-test baseline.
- Live `GET /plans` remains unavailable because the supplied ngrok endpoint returns `ERR_NGROK_3200`; response mappings cannot be verified against the backend.
