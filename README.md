# JOB SWIPPER (flutter_template)

Production-ready Flutter architecture template used as the starting point for the **JOB SWIPPER** app.

> **How to use this doc:** Read this file first when starting any new task. After every task that changes the folder
> structure, routing, dependencies, or core services, **update this documentation** so it always reflects the current state.

---

## 1. Overview

| Item             | Value                                                    |
| ---------------- | -------------------------------------------------------- |
| App name         | `JOB SWIPPER` (`AppStrings.appName`)                     |
| Version          | `1.0.0`                                                  |
| Package          | `flutter_template`                                       |
| Min SDK (Dart)   | `^3.11.4`                                                |
| Base URL         | `https://prithwithsahoo.com/api/v1/` (`AppUrls.baseUrl`) |
| State management | Riverpod (`StateNotifier`) + Freezed                     |
| Routing          | auto_route (codegen)                                     |
| Networking       | Dio + pretty_dio_logger                                  |
| Local storage    | Hive                                                     |
| Backend type     | Custom PHP/Laravel-style REST API (prithwithsahoo.com)   |

**Feature flags / current state:**

- Splash → Base page (bottom nav with Users list). Temporary routing (no auth gate yet).
- Auth screens, Home screen, chat socket/reverb, cache/network/persistence infra: **placeholders or commented out** (not yet active).

---

## 2. Dependencies (pubspec.yaml)

**Core:** `flutter_riverpod` (state), `auto_route` (navigation), `freezed` + `json_serializable` (models), `dartz` (Either/Unit).

**Networking:** `dio`, `pretty_dio_logger`, `connectivity_plus`, `http` (transitive for place autocomplete).

**Storage:** `hive`, `path_provider`.

**UI/UX:** `flutter_screenutil` (responsive), `google_fonts` (Poppins), `shimmer`, `lottie`, `loading_animation_widget`, `oktoast` (toast), `pinput` (OTP), `carousel_slider`, `cached_network_image`, `pull_to_refresh`.

**Media/Geo:** `image_picker`, `image_cropper`, `geolocator`, `flutter_google_maps_webservices` (places autocomplete), `url_launcher`.

**Notifications/Security:** `firebase_core`, `firebase_messaging`, `flutter_local_notifications`, `app_settings`, `screen_protector` (blocks screenshots).

**Dev:** `build_runner`, `auto_route_generator`, `freezed`, `json_serializable`, `flutter_launcher_icons`.

### Code generation

Run after modifying models / routes:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Generated files (`.g.dart`, `.freezed.dart`, `.gr.dart`) are committed to the repo.

---

## 3. Folder Structure

```
lib/
├── main.dart                      # App entry: Firebase, notifications, screen protector,
│                                  #   orientation lock, ScreenUtil, OKToast, ProviderScope
│
├── core/                          # Reusable, app-agnostic building blocks
│   ├── constants/                 # Static values used across the app
│   │   ├── api_endpoints.dart     #   API endpoint paths (signup, signin, users, ...)
│   │   ├── app_api_keys.dart      #   Google Maps / 3rd-party keys (currently empty)
│   │   ├── app_assets.dart        #   Asset path constants (images/, animations/, icons/)
│   │   ├── app_strings.dart       #   App name, version, support email
│   │   └── app_urls.dart          #   baseUrl
│   │
│   ├── infrastructure/            # Low-level implementation details (data layer)
│   │   ├── dio_exceptions.dart    #   Maps DioException → user-friendly message
│   │   ├── hive_database.dart     #   Hive box wrapper + AppPreferenceKeys (themeMode, token, userId, userRole)
│   │   ├── cache/                 #   (empty – future caching layer)
│   │   ├── network/               #   (empty – future network layer)
│   │   └── persistence/           #   (empty – future persistence layer)
│   │
│   ├── model/                     # Data models (Freezed + json_serializable)
│   │   ├── user_model.dart        #   User + .freezed/.g generated files
│   │   └── place/
│   │       └── place_auto_complete_response.dart  # Google Places autocomplete response
│   │
│   ├── presentation/              # Shared presentation layer
│   │   └── error_boundaries/      #   (empty – future error/fallback UI)
│   │
│   ├── routes/                    # auto_route config
│   │   ├── app_router.dart        #   Route definitions (Splash "/", Base "/basePage")
│   │   └── app_router.gr.dart     #   Generated (do not edit manually)
│   │
│   ├── services/                  # App-level services (singletons)
│   │   ├── chat/
│   │   │   ├── chat_socket_service.dart  #   Socket.IO client (commented out)
│   │   │   └── reverb_service.dart        #   Pusher/Reverb client (commented out)
│   │   ├── network/
│   │   │   ├── network_services.dart              #   Wrapper showing no-internet page
│   │   │   └── nointernet_connection_page.dart    #   Offline UI with settings shortcuts
│   │   └── notification/
│   │       ├── firebase_notification_service.dart #   FCM init, token, foreground/background handlers
│   │       ├── local_notification_service.dart    #   flutter_local_notifications + channel
│   │       └── notification_navigation.dart       #   Notification payload → route navigation
│   │
│   ├── shared/                    # Global providers
│   │   └── providers.dart         #   dioProvider, hiveProvider, placesProvider, locationUriProvider
│   │
│   ├── shimmer/                   # Shimmer placeholders
│   │   └── shimmer_demo_page.dart #   Demo skeleton (reference implementation)
│   │
│   ├── styles/                    # Theme & typography
│   │   ├── app_colors.dart        #   AppColors (primary, secondary, grey, background...)
│   │   └── app_text_style.dart    #   AppTextStyles (Poppins weights)
│   │
│   └── utils/                     # Helpers
│       ├── app_log.dart           #   AppLog.log wrapper
│       ├── autocomplete_prediction.dart  #   Place prediction model
│       ├── common_icons.dart      #   Icon set from 'broken'/'broken_filled' fonts (generated)
│       ├── common_utils.dart      #   statusHeight, navHeight, dismissKeyboard, date formatting
│       ├── crop_aspect_ratio.dart #   Image cropper helper + custom 2:3 preset
│       ├── debouncer.dart         #   Debouncer (fixed 1000ms)
│       ├── network_utils.dart     #   Places autocomplete fetch + reverse geocoding
│       ├── toast.dart             #   showToastMessage / showDioError
│       └── validator.dart         #   password, email, mobile, URL, image-file validators
│
├── features/                       # Feature screens (feature-first, split into layers)
│   ├── auth/                      #   (empty – future login/signup/OTP/forgot-password)
│   │
│   ├── base/                      # Main shell with bottom navigation
│   │   ├── application/
│   │   │   ├── base_notifier.dart #     BaseNotifier (bottom index, users fetch, device token, close app, logout)
│   │   │   ├── base_state.dart    #     BaseState (Freezed)
│   │   │   └── base_state.freezed.dart
│   │   ├── presentation/
│   │   │   ├── base_page.dart     #     Scaffold + PageView + BottomNavigationBar (4 tabs)
│   │   │   └── pages/
│   │   │       └── users_page.dart #    Users list with pull-to-refresh + pagination
│   │   └── shared/
│   │       └── providers.dart     #     baseNotifierProvider
│   │
│   ├── home/                      #   (empty – future home feature)
│   │
│   └── splash/
│       ├── application/
│       │   ├── splash_notifier.dart  # SplashNotifier (theme, FCM token, connectivity monitor)
│       │   ├── splash_state.dart     # SplashState (Freezed)
│       │   └── splash_state.freezed.dart
│       ├── presentation/
│       │   └── splash_page.dart      # Splash UI → navigates to Base
│       └── shared/
│           └── provider.dart         # splashNotifierProvider
│
└── widgets/                       # Reusable UI widgets
    ├── common_app_button.dart     #   Button (solid/outline, loading, icon)
    ├── common_image_widget.dart   #   Cached network image w/ placeholder/error fallback
    └── common_textfield.dart      #   Styled text field

assets/
├── animations/  (blue_loading.json – Lottie)
├── fonts/       (broken.ttf, broken_filled.ttf – icon fonts)
├── icons/       (uim--airplay.png + 2x/3x variants)
└── images/      (app assets, e.g. applogo.png, icons8-whatsapp-100.png)

test/
└── widget_test.dart   # Default Flutter smoke test (still the counter template)
```

---

## 4. Architecture & Conventions

### Layering model (per feature)

Every feature folder (`features/<feature>`) follows the same internal split:

| Folder          | Layer          | Responsibility                                               |
| --------------- | -------------- | ------------------------------------------------------------ |
| `application/`  | Business logic | `*Notifier` (StateNotifier) + `*State` (Freezed)             |
| `presentation/` | UI             | `*Page` widgets (annotated `@RoutePage()`)                   |
| `shared/`       | Wiring         | `provider.dart` – exposes the feature's Riverpod provider(s) |

- **State** is a Freezed immutable class; **Notifier** exposes methods that call APIs/services and emit new state via `state = state.copyWith(...)`.
- **Providers** are declared in `shared/provider(s).dart`, constructing notifiers with deps read from global providers (`dioProvider`, `hiveProvider`).
- **Pages** are `ConsumerWidget`/`ConsumerStatefulWidget` and use `ref.watch(provider)` / `ref.read(provider.notifier)`.

### Dependency direction

`presentation → shared → application → core`. Features never import each other's internals; shared code lives in `core/`.

### Global providers (core/shared/providers.dart)

- `dioProvider` – shared `Dio()` instance. Configured in `main.dart` `initializationProvider` (timeouts, baseUrl, logger interceptor).
- `hiveProvider` – `HiveDatabase` singleton wrapper.
- `placesProvider` – `GoogleMapsPlaces` (requires `AppApiKeys.key`).
- `locationUriProvider` – builds Google Places autocomplete `Uri` per query.

### Bootstrap flow (main.dart)

1. `ScreenProtector.preventScreenshotOn()` – blocks screenshots/recording.
2. `Firebase.initializeApp()` (options commented out).
3. Init local + firebase notification services; handle terminated message.
4. Lock orientation to portrait, hide keyboard.
5. `ProviderScope` → `MyApp`.
6. `initializationProvider` (started in `initState`): init Hive → concurrently initialize theme, fetch FCM token, check internet → configure Dio.

### Routing (auto_route)

- Routes defined in `core/routes/app_router.dart`: `/` → Splash (initial), `/basePage` → Base.
- Add a route: add `@RoutePage()` on the page, add an `AutoRoute` entry, re-run build_runner.
- Notification navigation (`NotificationNavigation`) currently pushes `BaseRoute` for all routes; extend the switch with real routes as they are built.

### Persistence keys (`AppPreferenceKeys` in hive_database.dart)

`themeMode`, `token`, `userId`, `userRole` (stored in Hive box `Database`).

---

## 5. API Endpoints (ApiEndpoints)

| Endpoint constant  | Path                    |
| ------------------ | ----------------------- |
| signUp             | `signup`                |
| signUpVerification | `signup/verification`   |
| signIn             | `signin`                |
| logout             | `auth/logout`           |
| resetPassword      | `reset/own/password`    |
| changePassword     | `change/own/password`   |
| userDetails        | `own/details`           |
| storeDeviceToken   | `store/own/devicetoken` |
| updateProfile      | `update/profile`        |
| uploadUserAssets   | `update/resume/avaters` |
| fetchAllUsers      | `users`                 |

Full URL = `AppUrls.baseUrl` + endpoint. **Auth token must be injected into the Dio headers** (interceptor not yet implemented; currently cleared by `BaseNotifier.unAuthenticatedUser`).

---

## 6. Key Files Cheat-Sheet

| Need to...                    | Open                                                                           |
| ----------------------------- | ------------------------------------------------------------------------------ |
| Change app name / version     | `core/constants/app_strings.dart`                                              |
| Change API base URL           | `core/constants/app_urls.dart`                                                 |
| Add an API endpoint           | `core/constants/api_endpoints.dart`                                            |
| Add Google Maps key           | `core/constants/app_api_keys.dart`                                             |
| Add a route                   | `core/routes/app_router.dart` + `@RoutePage()` on page                         |
| Add a model                   | new file under `core/model/` + run build_runner                                |
| Add a global service/provider | `core/shared/providers.dart`                                                   |
| Add colors / text styles      | `core/styles/`                                                                 |
| New screen                    | new folder `features/<feature>/` with `application`, `presentation`, `shared`  |
| Reusable UI                   | `lib/widgets/`                                                                 |
| Add assets/fonts              | put files in `assets/` + register in `pubspec.yaml`                            |
| Network error messages        | `core/infrastructure/dio_exceptions.dart`                                      |
| Local storage                 | `core/infrastructure/hive_database.dart` (`HiveDatabase`, `AppPreferenceKeys`) |
| Push notifications            | `core/services/notification/`                                                  |
| Offline handling              | `core/services/network/`                                                       |

---

## 7. Common Tasks

**Add a new screen (feature):**

1. Create `lib/features/<feature>/{application,presentation,shared}/`.
2. Create `*_state.dart` (Freezed) + `*_notifier.dart` (StateNotifier).
3. Create `*_page.dart` annotated with `@RoutePage()`.
4. Create `shared/provider.dart` exposing the `StateNotifierProvider`.
5. Register the route in `core/routes/app_router.dart`.
6. Run `flutter pub run build_runner build --delete-conflicting-outputs`.
7. **Update this documentation** (structure + cheat-sheet).

**Add a model:**

1. Create `lib/core/model/<name>_model.dart` with `@freezed` + `@JsonSerializable`.
2. Run build_runner to generate `.g.dart` / `.freezed.dart`.
3. Update the structure section above.

---

## 8. Documentation Update Rules (IMPORTANT)

Keep this README in sync with the code. Whenever you complete a task, update the relevant sections:

- **Folder structure changed** (new file/folder) → update §3 tree.
- **New dependency / removed dependency** → update §2.
- **New route** → update §4 Routing + tree.
- **New API endpoint** → update §5 table.
- **New provider / service / model** → update §6 cheat-sheet + tree.
- **Behavior change** (auth flow, splash routing, notification handling) → update §1 / §4.

Keep the doc concise but complete: it should be possible to understand the whole project from this file alone.
