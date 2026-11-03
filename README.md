# top_dub

Flutter client for the [top_dub backend](../../Backend/top_dub_backend). It shows ranked Dublin rentals, Irish job
searches, the latest Irish news and the top places to visit.

- **Rentals**: ranks MyHome.ie listings by value, location, agent reviews and perks. Each card shows the score
  and its breakdown, and a detail page explains every component.
- **Jobs**: LinkedIn (plus Jooble if configured) results, newest first, with each source's status and
  pre-filled links to Indeed, IrishJobs, Jobs.ie and Glassdoor.
- **News**: the latest headlines from RTÉ, The Irish Times, the Irish Independent, TheJournal.ie, the Irish Examiner
  and Dublin Live, for all of Ireland or only Dublin, with a headline filter and pull to refresh. Each story opens
  in the browser.
- **Places**: a curated list of places to visit in Dublin or across Ireland, ranked by how many Wikipedia language
  editions cover them, with a category filter, photo, summary, distance from the city centre, and links to Wikipedia
  and the map.

## Run

Start the backend first (`make dev` in `top_dub_backend`, port 8000), then:

```bash
flutter pub get
dart run build_runner build -d     # freezed / json_serializable
flutter run -d macos               # or an iOS simulator / Android emulator / chrome
```

| Target | Default backend URL |
|---|---|
| Android emulator | `http://10.0.2.2:8000` |
| Everything else | `http://localhost:8000` |

To change it (e.g. for a physical phone on your LAN), set `API_BASE_URL` in `.env`:

```bash
cp .env.example .env   # required once: .env is a bundled asset, so the build fails without it
```

A `--dart-define=API_BASE_URL=...` flag overrides `.env`. `.env` is gitignored, but it ships inside the app
bundle, so never put secrets in it.

> **Web:** the backend has no CORS middleware, so `flutter run -d chrome` needs `CORSMiddleware` added to
> `app/main.py` first.

The first rentals search scrapes live and can take about a minute. Repeat searches hit the backend's 30-minute cache.

## Architecture

```
lib/
  app/        bootstrap, App (MaterialApp.router), go_router config, get_it locator, BlocObserver
  core/       ApiClient (package:http), AppFailure, theme, adaptive shell, shared widgets
  features/
    rentals/  data/ (freezed models, filters, repository) · presentation/ (bloc, view, widgets)
    jobs/     same layout
    news/     same layout
    places/   same layout
  l10n/       ARB files (en, pt) → generated AppLocalizations
```

- **Layers:** UI → Bloc/Cubit → Repository → ApiClient. Repositories turn `ApiException` into typed
  `AppException(AppFailure)`, and the UI maps failures to localized text.
- **State:** `RentalsSearchBloc` and `JobsSearchBloc` use `restartable()`, so a new search replaces the one in
  flight. Their single-constructor state keeps old results on screen while a new search loads.
  `RentalDetailCubit` reads from the repository's session cache, since the backend has no per-listing endpoint.
- **DI:** plain get_it. Each Page owns its bloc (factory, closed in `dispose`). Child widgets take only data and
  callbacks.
- **Routing:** `StatefulShellRoute` with four branches (`/rentals`, `/rentals/listing/:id`, `/jobs`, `/news`, `/places`) and path URLs
  on web.
- **Responsive:** decided by available width, never by device type:
  - under 600 dp: bottom `NavigationBar`, filters in a bottom sheet;
  - 600 dp and up: `NavigationRail` (extended from 1200 dp);
  - 900 dp and up: filters panel beside the results;
  - result cards fill as many ~440 dp columns as fit, with no fixed heights.
- **Accessibility:**
  - every control has an l10n label, and each rental card is one button with a spoken summary;
  - score meters are single labelled nodes, and section titles are headers;
  - results are announced with `SemanticsService.sendAnnouncement`, and status text uses live regions;
  - text scales to 200% without overflow, and status never relies on color alone.

## Checks

```bash
flutter analyze
flutter test        # bloc, repository, API client, widget, a11y-guideline and responsive tests
```
