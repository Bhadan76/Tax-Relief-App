# TaxRelief User API Integration Design

## Understanding and scope

- Integrate user-facing endpoints from the supplied Postman collection into the existing Flutter/GetX Clean Architecture application.
- Exclude admin APIs and server-to-server webhooks.
- Preserve existing UI design, navigation, and application behavior while replacing applicable dummy data with API-backed data.
- Reuse the current Dio client, secure token storage, refresh handling, API envelope/error handling, repositories, controllers, and bindings.
- Do not invent request fields or represent unverified response shapes as complete.
- Complete feature wiring, endpoint accounting, focused mocked tests, and final Flutter validation. Do not commit or push without a separate request.

The collection contains 73 non-admin/non-webhook request variants (71 distinct method/path pairs). Reconcile this baseline with applicable app behavior in the tracker rather than treating the count as proof of completion.

## Assumptions and constraints

- The supplied Postman collection remains authoritative for request paths, methods, fields, and documented response envelope.
- Response examples are absent and the API base URL was previously unreachable. Schema-dependent mappings must therefore be verified using sanitized examples or a reachable test backend; until then, mark them response-unverified.
- Preserve current interaction and pagination patterns; do not introduce speculative caching or scaling layers.
- API failures remain visible and should not produce success-shaped fallbacks. Avoid logging credentials, tokens, or tax-document contents.
- Use mocked Dio responses for tests, especially for destructive operations. Do not perform destructive live requests.
- Do not fabricate device tokens when no FCM provider is configured. Do not depend on development-only subscription endpoints in production.

## Design

Keep the existing feature boundaries. Each feature uses its remote data source for collection-defined HTTP requests, its repository for mapping known response contracts, and the existing GetX controller/binding for screen integration. Keep shared networking, authentication, token refresh, and API error handling centralized. Reuse existing screens and change only what is needed to show real loading, empty, and error states.

Deliver in feature slices. First reconcile existing API work and request contracts; then complete remaining user features (documents/forms, fax, tax services, articles, notifications, and FAQs/support/legal content), validating each slice with focused mocked tests before proceeding. Existing partial auth, profile, home, subscription, and chat work must also be contract-checked and completed. Maintain the requested endpoint tracker with separate statuses for request contract, response mapping, repository, controller/screen, and test coverage.

The shared client handles the documented success/error envelope, bearer tokens, refresh serialization, and unauthorized-session cleanup. Preserve useful server error messages and documented error codes. Apply file type/size checks and permission handling before file/location operations. Temporary document URLs are opened without logging sensitive content. Production-disabled development APIs and unavailable backend configuration are reported explicitly.

## Verification

Add focused mocked-Dio tests for request payloads and endpoint paths, envelope/error parsing, refresh concurrency, multipart calls, and feature-specific repository/controller behavior. Never test destructive requests against real user data. Run dependency resolution, Dart formatting, `flutter analyze`, and the existing Flutter test suite. Distinguish known baseline widget-test failures from regressions; report unverified backend-dependent response mappings and integration limitations explicitly.

## Decision log

| Decision | Alternatives considered | Rationale |
| --- | --- | --- |
| Use the Postman collection as the request-contract source of truth; exclude admin and webhook calls. | Implement all server routes or infer routes from UI. | The requested mobile scope excludes privileged/server-to-server calls and requires exact collection contracts. |
| Work contract-first, feature-by-feature. | One broad implementation pass; pause everything until backend access is restored. | Smaller slices reduce regression risk while allowing verified request-layer progress. |
| Do not guess missing response schemas; mark those integrations unverified until evidence exists. | Assume conventional field names or claim the endpoint complete from a service method. | Avoids silent data corruption and success claims unsupported by the collection. |
| Preserve current screens/navigation and use mocks only for tests. | Redesign screens or use mock success in production. | Maintains UX and keeps live API failures visible. |
| Do not commit/push or make destructive live calls. | Publish changes or validate mutations against production. | Neither action is needed to implement safely; user data must not be put at risk. |
