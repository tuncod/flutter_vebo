# VEBO Flutter

Native-first Flutter client for [VEBO](https://github.com/tuncod/vebo).

## Project goals

- Android is the primary target.
- Flutter Web is a preview/testing target, not the production web frontend.
- The existing Nuxt/Nitro backend remains the source of truth.
- GraphQL over HTTP is used for application data.
- Better Auth is used for authentication. The backend currently enables both `expo()` and `bearer()`.
- CDN images should display their BlurHash placeholders while loading.

## API endpoints

| Service | URL |
|---|---|
| API base | `https://vebo-eta.vercel.app/api` |
| GraphQL | `https://vebo-eta.vercel.app/api/graphql` |
| Better Auth | `https://vebo-eta.vercel.app/api/auth` |

## Getting started

Install the Flutter stable SDK, then generate the platform folders and fetch dependencies:

```bash
flutter create --platforms=android,web --org com.vebo --project-name vebo_flutter .
flutter pub get
flutter run
```

For Android, connect a physical device with USB debugging enabled. Flutter Web can be used as a remote UI/API preview:

```bash
flutter run -d chrome
```

## Configuration

The app uses Dart compile-time defines. Defaults point to the VEBO deployment above:

```bash
flutter run \
  --dart-define=VEBO_API_URL=https://vebo-eta.vercel.app/api \
  --dart-define=VEBO_GRAPHQL_URL=https://vebo-eta.vercel.app/api/graphql
```

Available defines: `VEBO_API_URL`, `VEBO_GRAPHQL_URL`, `VEBO_AUTH_URL`.

Never commit API secrets, signing keys, keystores, or production credentials.

## Planned stack

- Flutter / Dart
- Riverpod for app state and dependency injection
- go_router for navigation
- graphql_flutter for GraphQL
- flutter_better_auth for Better Auth integration (validate package behavior against the existing server config before relying on every feature)
- flutter_secure_storage for secrets/session material where required
- cached_network_image + flutter_blurhash for remote images

## CI

GitHub Actions validates the Dart code and builds an Android release APK, Android App Bundle (AAB), and Flutter Web app.

### Vercel deployment

The workflow deploys the Flutter Web build to Vercel after CI succeeds:
- Pushes to `main` deploy to **Production**.
- Pull requests from branches in this repository deploy **Preview** URLs.
- Pull requests from forks do not deploy because GitHub does not expose repository secrets to fork workflows.
- Android APK/AAB artifacts continue to be uploaded separately.

Create a **separate Vercel project** for this repository. Do not reuse the Nuxt VEBO project. The simplest way to create it without enabling duplicate automatic Git deployments is with the Vercel CLI from the repository root:

```bash
npm install --global vercel
vercel login
vercel link
```

Choose **Create a new project** when prompted. This creates `.vercel/project.json`. Copy its `orgId` and `projectId` values. Create a Vercel access token in the Vercel dashboard.

Add these GitHub Actions repository secrets (Settings → Secrets and variables → Actions):
- `VERCEL_TOKEN`: a Vercel access token.
- `VERCEL_ORG_ID`: the team/account ID from the Vercel project's settings.
- `VERCEL_PROJECT_ID`: the ID of the dedicated Flutter Web Vercel project.

The workflow downloads the Flutter Web artifact, then uses the Vercel CLI Build Output API flow to package and deploy it. `vercel.json` points Vercel at `build/web` and configures SPA fallback routing. No Flutter SDK is needed on Vercel's servers.

The Android builds are not yet Play Store signed. Configure an upload keystore and signing secrets before publishing.
