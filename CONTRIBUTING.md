<div align="center">

# Contributing to Fitora

</div>

---

## Before you start

- **Bugs and small fixes:** open a pull request straight away.
- **Anything bigger:** open an issue first so we can agree on the direction
  before you spend an evening on it.
- **Translations:** edit the `.arb` file of your language and send a pull
  request, see [TRANSLATING.md](TRANSLATING.md).

## Working on an issue

Comment on the issue to use these commands:

| Command | What it does |
|---|---|
| `/claim` | Ask to work on the issue. |
| `/unclaim` | Step back so someone else can take it. |

**Nobody is assigned until the maintainer approves the issue** with `/approved`,
no matter how many claims or comments it has. Once it is approved, the first
person who claimed it is assigned automatically (the maintainer can also pick
someone directly), and later claims on an approved, unassigned issue are assigned
straight away. If an issue is not approved, it won't be worked on.

Fitora is maintained by a small team, so reviews can take a while. Thanks for your patience!

## Two rules that never bend

1. **No accounts, no logins, no remote user data.** Ever.
2. **No network.** The app has no `INTERNET` permission and no analytics, and it
   stays that way. A feature that needs a server is a feature Fitora won't have.

Anything that keeps working on a phone in flight mode is fair game.

## Getting set up

```bash
flutter pub get
flutter gen-l10n     # regenerate localization strings after editing .arb files
flutter analyze      # must report zero issues
flutter test         # 1200+ tests, all of them should pass
flutter run
```

Server tests:

```bash
cd server
dart pub get
dart test
```

Requires Flutter 3.41+ (Dart 3.11+). Android is the primary target; Wear OS,
web, and the self-hosted server live in `wear/`, `lib/wear/`, and `server/`.

## Where things live

```
lib/
├── app/          the MaterialApp, the shell and the bottom nav
├── catalog/      the exercise database and the body-map SVG paths
├── l10n/         ARB translations + generated strings
├── models/       plain data classes (exercise, workout, profile…)
├── screens/      one file per screen
├── services/     storage, backup/import, alarms, home-screen widgets, AI coach
├── state/        FitState, split by area (settings, library, stats, workout…)
├── theme/        colours and text styles
└── widgets/      shared UI pieces
```

The exercise catalogue is `catalog/exercise_catalog.dart`, and
`catalog/exercise_aliases.dart` is the plain list that lets people search an
exercise by the name another app gives it — one line per exercise, add yours there.

`FitState` is the single source of truth. It lives in `state/fit_state.dart` and
is split across `part` files by area, so you can work on statistics without
scrolling past the rest of the app. `fit` is its one global instance.

For a deeper tour, read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## House style

- **No comments.** Names and structure carry the meaning; the reason for a
  change goes in the commit message, not in the file.
- Text the user can read **always** goes through `t.<key>` and an ARB entry —
  never a literal in a widget. A test enforces this.
- Add new user-facing strings to `lib/l10n/app_en.arb` and every locale file
  so all 22 languages stay complete, then run `flutter gen-l10n`.
- Run `flutter analyze` and `flutter test` before opening a pull request.
