# LauncherTest Flutter

A Flutter port of the original Kotlin/Compose **LauncherTest** Android app. Same feature set, same Pexels API, same offline-first caching — but built with Flutter, Bloc, and Drift.

The original Kotlin project lives at [`D:\Projects\launchertest`](../launchertest/).

---

## What it does

A small photo gallery powered by the [Pexels API](https://www.pexels.com/api/):

- **Splash** screen with a logo fade-in, routes to login or home based on session.
- **Login** (hardcoded credentials — `test` / `123456`). Session persisted across restarts.
- **Photo grid** — 2-column paginated grid of curated photos with pull-to-refresh, offline cache, and shimmer skeletons during loading.
- **Photo detail** — full image with photographer, average-color swatch, and dimensions.
- **Logout** from the grid's top app bar.

Cached photos remain visible offline.

---

## Architecture

**Clean Architecture + Feature-first** organization. State is managed exclusively with [Bloc](https://bloclibrary.dev).

```
lib/
├── main.dart              # entrypoint → bootstrap()
├── bootstrap.dart         # DI init, BlocObserver, runApp
├── app.dart               # MaterialApp.router + SessionBloc provider
├── core/                  # cross-feature infrastructure
│   ├── constants/         # API key, base URL, paging config
│   ├── di/                # get_it + injectable wiring (generated)
│   ├── error/             # Failure sealed class + exceptions
│   ├── network/           # Dio client + auth/logging/connectivity interceptors
│   ├── storage/           # Drift database + photos / remote_keys tables
│   ├── theme/             # Material 3 colors, typography, ThemeData
│   ├── router/            # go_router + auth-guard redirect
│   ├── utils/             # Result<T, E>, BlocObserver
│   └── widgets/           # ErrorView, EmptyState, ShimmerBox, AppendErrorItem
└── features/
    ├── session/           # app-scoped SessionBloc, SharedPreferences
    ├── auth/              # LoginBloc, SplashPage, LoginPage
    ├── photos/            # PhotosBloc, PhotoRepository (offline-first), grid page
    └── photo_detail/      # PhotoDetailBloc, detail page
```

Each feature owns three layers:

- **`domain/`** — entities (freezed), repository abstractions, use cases. No Flutter imports.
- **`data/`** — DTOs (json_serializable), remote/local data sources, mappers, repository impls.
- **`presentation/`** — Blocs, pages, widgets.

### Bloc hierarchy

| Bloc | Scope | Responsibility |
|---|---|---|
| `SessionBloc` | App-scoped (singleton) | Single source of truth for auth state. Listens to a SharedPreferences-backed stream. Drives the router's auth redirect. |
| `LoginBloc` | Login page only | Username/password form state, `droppable` submit, calls `LoginUseCase`. |
| `PhotosBloc` | Grid page only | Pagination state machine. `droppable` next-page, `restartable` refresh. Subscribes to the cache stream so cached rows render instantly. |
| `PhotoDetailBloc` | Detail page only | `restartable` fetch per photo id, with cache stream for reactive updates. |

State classes use `freezed` sealed unions; event handlers use `bloc_concurrency` transformers to prevent overlapping work.

### Offline-first pagination

`PhotoRepositoryImpl.fetchPage()` writes every fetched page into Drift. `PhotosBloc.watchCachedPhotos()` is a reactive stream from the DB, so the grid renders cached photos immediately on cold start and survives airplane mode. The Bloc itself only owns `page`, `hasReachedEnd`, and loading flags — the list comes from the cache stream.

The scroll listener in `PhotoGridPage` fires `nextPageRequested` when the user is within 600px of the bottom; the `droppable` transformer prevents overlapping fetches.

---

## Tech stack

| Concern | Package |
|---|---|
| State management | `flutter_bloc`, `bloc_concurrency` |
| Immutable models / sealed unions | `freezed` + `freezed_annotation` |
| JSON codegen | `json_serializable` + `json_annotation` |
| HTTP | `dio` |
| Local DB (offline cache) | `drift` + `sqlite3_flutter_libs` |
| Session storage | `shared_preferences` |
| Dependency injection | `get_it` + `injectable` |
| Navigation | `go_router` |
| Connectivity | `connectivity_plus` |
| Image loading | `cached_network_image` |
| Loading skeletons | `shimmer` |
| Streams | `rxdart` |

**Flutter / Dart:** Flutter 3.38.5, Dart SDK `^3.10.4`.

---

## Getting started

### Prerequisites

- Flutter SDK 3.38.x (channel `stable`)
- Android SDK + connected device or emulator (project is configured for Android; iOS Runner exists but untested)

### Install + run

```powershell
cd D:\Projects\launchertest_flutter
flutter pub get
dart run build_runner build --force-jit
flutter run
```

**Login:** `test` / `123456`.

### Codegen

Anything `freezed`, `json_serializable`, `drift`, or `injectable` generates from the build runner. After editing any annotated file:

```powershell
dart run build_runner build --force-jit
```

> The `--force-jit` flag is required. `sqlite3_flutter_libs` uses Dart's new native build hooks, which the default AOT path in `build_runner` doesn't support yet (`'dart compile' does not support build hooks`). `--force-jit` runs the build script in JIT mode and works around it. Use `watch` for continuous codegen:
>
> ```powershell
> dart run build_runner watch --force-jit
> ```

### Verify

```powershell
flutter analyze       # static analysis, should report 0 issues
flutter test          # unit tests
```

---

## API key

The Pexels API key is hardcoded in [`lib/core/constants/api_constants.dart`](lib/core/constants/api_constants.dart) — same key as the original Kotlin project. The Pexels free tier allows 200 requests/hour and 20,000/month. If you hit a `401`, get your own key at https://www.pexels.com/api/ and replace `pexelsApiKey`.

---

## Differences from the Kotlin original

The Flutter version is feature-equivalent. Notable structural shifts:

- **No `RemoteMediator`** — the offline-first merge lives directly in `PhotoRepositoryImpl`. The Bloc subscribes to the cache stream and only manages page index + loading flags. Simpler and easier to test.
- **Single source of truth for session** — `SessionBloc` replaces the `SessionViewModel` + DataStore observation in the Kotlin project. The router's `refreshListenable` watches it and redirects automatically.
- **Drift instead of Room** — same schema, same flattened `Src` columns, but type-safe Dart queries and reactive `Stream<List<PhotoRow>>` instead of `Flow<PagingData<Photo>>`.
- **`go_router` instead of Navigation Compose** — declarative routes with a redirect-based auth guard.

---

## Project layout reference

The hand-written code (70 files) is everything under `lib/` except the generated outputs:

- `*.freezed.dart` — freezed unions and data classes
- `*.g.dart` — JSON serializers and Drift codegen
- `injection.config.dart` — injectable DI registry
- `app_database.g.dart` — Drift schema

These regenerate from `dart run build_runner build --force-jit` and are typically committed for CI simplicity.
