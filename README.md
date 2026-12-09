# VEBO Flutter

Native-first Flutter client for [VEBO](https://github.com/tuncod/vebo).

## Project goals

- Android is the primary target.
- Flutter Web is a preview/testing target, not the production web frontend.
- The existing Nuxt/Nitro backend remains the source of truth.
- GraphQL over HTTP is used for application data.
- Better Auth is used for authentication, with the existing `expo()` and `bearer()` plugins.
- CDN images should display their BlurHash placeholders while loading.

## Backend

Production API base URL:

```text
https://vebo-eta.vercel.app/api
```

GraphQL endpoint:

```text
https://vebo-eta.vercel.app/api/graphql
```

Use the single-slash GraphQL path. Do not use `/api//graphql`.

## Development status

This repository is being bootstrapped. The Flutter SDK-generated platform folders (`android/`, `web/`, etc.) must be generated with Flutter before the first CI build.

## Planned stack

- Flutter / Dart
- Riverpod for app state
- go_router for navigation
- graphql_flutter for GraphQL
- flutter_better_auth for Better Auth integration (validate the package against the server config before relying on every feature)
- flutter_secure_storage for secrets/session material where required
- cached_network_image + flutter_blurhash for remote images

## Configuration

Runtime configuration will be supplied through Dart compile-time defines, not committed secrets:

- `VEBO_API_URL`: API base URL; production default is `https://vebo-eta.vercel.app/api`
- `VEBO_GRAPHQL_URL`: GraphQL endpoint; production default is `https://vebo-eta.vercel.app/api/graphql`

Never commit API secrets, signing keys, keystores, or production credentials.

## CI/CD

The intended GitHub Actions workflow will:

1. Run tests and static analysis.
2. Build an Android APK and AAB.
3. Build Flutter Web and deploy the preview to a separate Vercel project.

Vercel and Android signing secrets must be configured in GitHub Actions before deployment/release automation is enabled.
