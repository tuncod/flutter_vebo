# AGENTS.md

## Project boundaries

- This repository contains only the VEBO Flutter client.
- The Nuxt/Nitro backend lives in the separate `tuncod/vebo` repository and remains the source of truth.
- Do not modify the backend or its repository unless the user explicitly requests it.
- Android is the primary app target. Flutter Web exists for preview/testing only.

## Architecture

- Keep API access behind repositories/data sources.
- Use GraphQL over HTTP for VEBO application data.
- Keep Better Auth integration isolated under `lib/core/auth/`.
- Keep GraphQL client configuration under `lib/core/graphql/`.
- Use Riverpod for dependency injection and app state.
- Use go_router for navigation.
- Use BlurHash values returned by the API as image loading placeholders.
- Never trust a client-supplied user ID for authorization; the backend must derive identity from the authenticated session.

## Authentication

- Existing backend has Better Auth `expo()` and `bearer()` plugins enabled.
- Preserve compatibility with existing Nuxt cookie sessions.
- Do not introduce a separate user database or duplicate authentication system.
- Confirm the selected Flutter Better Auth package's exact session/token behavior before wiring GraphQL auth headers.
- Store credentials using platform-secure storage; never use plain preferences for secrets.
- Do not log tokens, cookies, passwords, or authorization headers.

## Code quality

- Prefer small, feature-oriented files and explicit types.
- Run `dart format .`, `flutter analyze`, and `flutter test` after meaningful changes.
- Avoid adding dependencies without a clear use case.
- Keep Android behavior native-first; do not compromise the mobile app just to make the web preview work.

## Configuration and secrets

- Use compile-time configuration or environment-specific configuration for API base URLs.
- Never commit secrets, signing keys, keystores, or private credentials.
- Keep CI secrets in GitHub Actions Secrets.
