# LauncherTest Flutter

A simplified, clean Flutter port of the original Kotlin/Compose **LauncherTest** Android app. Same Pexels API integration, but built with pure, manual Dart implementations using the Bloc architecture, and containing **zero code generation**.

The original Kotlin project lives at [`D:\Projects\launchertest`](../launchertest/).

---

## What it does

A small photo gallery powered by the [Pexels API](https://www.pexels.com/api/):

- **Splash** screen with a logo fade-in, routing to login or home based on session.
- **Login** (hardcoded credentials — `test` / `123456`). Session is persisted locally using `SharedPreferences`.
- **Photo list** — A beautiful single-column list of curated photos with pull-to-refresh and skeleton loaders during network requests.
- **Photo detail** — Full-screen image with photographer info and aspect-ratio metadata.
- **Logout** from the list's top app bar.

---

## Architecture

**Clean Architecture + Feature-first** organization. State is managed exclusively with [Bloc](https://bloclibrary.dev) and [Cubit](https://bloclibrary.dev/bloc-concepts/#cubit).

```
lib/
├── main.dart              # entrypoint → bootstrap()
├── bootstrap.dart         # DI init, BlocObserver, runApp
├── app.dart               # MaterialApp.router + SessionCubit provider
├── core/                  # cross-feature infrastructure
│   ├── api_constants.dart # API configurations
│   ├── injection.dart     # Manual DI using GetIt
│   ├── failures.dart      # Failure entities (NetworkFailure, etc.)
│   ├── exceptions.dart    # Network exceptions
│   ├── network/           # Dio client + interceptors
│   ├── theme/             # Material 3 colors, typography, ThemeData
│   ├── router/            # go_router + auth-guard redirects
│   ├── utils/             # Result<T, E> utils
│   └── widgets/           # ErrorView, EmptyState, ShimmerBox, CheckedImageView
└── features/
    ├── session/           # app-scoped SessionCubit, SharedPreferences
    ├── auth/              # LoginCubit, SplashPage, LoginPage
    ├── photos/            # PhotosBloc, PhotoRepository, list card, main list view page
    └── photo_detail/      # PhotoDetailCubit, detail page
```

### State Management Hierarchy

| Bloc / Cubit | Scope | Responsibility |
|---|---|---|
| `SessionCubit` | App-scoped | Single source of truth for auth state. Listens to SharedPreferences. Drives the router's auth redirect. |
| `LoginCubit` | Login page only | Handles username/password validation and login submissions. |
| `PhotosBloc` | List page only | Manages fetching curated photos. Handles started, refresh, and retry events directly via repository. |
| `PhotoDetailCubit`| Detail page only | Loads single photo metadata from the repository dynamically by ID. |

---

## Tech stack

| Concern | Package |
|---|---|
| State management | `flutter_bloc` |
| HTTP client | `dio` |
| Session storage | `shared_preferences` |
| Dependency injection | `get_it` |
| Navigation | `go_router` |
| Connectivity | `connectivity_plus` |
| Image loading | `cached_network_image` via global `CheckedImageView` |
| Loading skeletons | `shimmer` |

**Flutter / Dart:** Flutter 3.38.5, Dart SDK `^3.10.4`.

---

## Getting started

### Prerequisites

- Flutter SDK 3.38.x (channel `stable`)
- Android SDK + connected device or emulator

### Install & Run

Since the codebase uses **no code generation** (`build_runner` is completely removed), you can run the app directly:

```powershell
cd D:\Projects\launchertest_flutter
flutter pub get
flutter run
```

**Login:** `test` / `123456`.

### Verify

To verify code quality and tests:

```powershell
flutter analyze       # static analysis, should report 0 issues
flutter test          # unit tests
```

---

## API key

The Pexels API key is hardcoded in [`lib/core/api_constants.dart`](lib/core/api_constants.dart). The Pexels free tier allows 200 requests/hour and 20,000/month. If you hit a `401`, register for your own key at https://www.pexels.com/api/ and update `pexelsApiKey`.
