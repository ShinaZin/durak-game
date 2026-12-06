# Repository Guidelines

## Project Overview

Dart web port of the card game **Durak** (Russian trump game). Built with **over_react** (a Dart wrapper around React) and rendered to plain DOM.

- Package: `durak_game` (see `pubspec.yaml`)
- Status: **early development, "Not playable yet"** (README.md) — UI shells for hand/deck exist; dealing, trick play, scoring, and win conditions are not implemented.
- Created from Stagehand templates; docs and commit messages are in English.

## Architecture & Data Flow

```
web/index.html  → loads web/js/{react,react_dom}.js + main.dart.js (compiled at build time)
        │
web/main.dart  → ReactDOM.render(App()(), querySelector('#react_root'))
        │
web/app.dart   → root AppComponent: header (Start/Exit links) + Hand + Deck + HandEnemy
        │
web/game-objects/ → Card, Deck, Hand, HandEnemy components
        └─ web/game-objects/common.dart → CardType (suit symbols)
```

- **State model:** there is no central game state. Card data (`suite`, `power`) is generated inside `CardComponent`'s constructor (`web/game-objects/card.dart:28-34`) by shuffling `CardType` and `range(6, 14)` — every card instance is a fresh random card. No game loop, no `Future`/`Stream`, no `onClick` handlers yet (header buttons are decorative).
- **Rendering:** declarative `Dom.div()`/`Dom.a()` trees built in `render()`, reconciled by React. Styling via CSS classes (`web/css/`) joined with the `cn()` helper, plus inline style maps.
- **Input:** none wired yet. When adding handlers, use over_react event props on `Dom` elements.

## Key Directories

| Directory | Purpose |
|---|---|
| `web/` | Entire app: entry point, components, styles, assets |
| `web/game-objects/` | Game UI components (`card.dart`, `deck.dart`, `hand.dart`, `hand-enemy.dart`) and `CardType` (`common.dart`) |
| `web/helpers/` | Shared helpers: `range()`, `cn()`, `match()` (`common.dart`) |
| `web/controls/` | UI intent constants (`intent.dart` — `Intent.primary` etc. are CSS class names) |
| `web/css/` | Stylesheets: `styles.css` (main, ~45 KB), `common.css`, `card.css` — all linked from `index.html` |
| `web/images/` | Card back image (`card.jpg`) |
| `web/js/` | React 16.13.1 JS bundles referenced by `index.html` (committed) |

## Development Commands

Dart SDK 3.x is required (`sdk: '>=3.0.0 <4.0.0'` in `pubspec.yaml`). The project was migrated to Dart 3 (over_react 5.x, null safety); this machine has Dart 3.14.1 installed.

| Task | Command |
|---|---|
| Install deps | `dart pub get` |
| Lint | `dart analyze` |
| Build for web | `dart run build_runner build --release -o web:build` → deployable `build/` directory |
| Run (JS VM) | `dart run web/main.dart` |
| Test | `dart test` (no tests exist — see Testing & QA) |

**Caveat:** `main.dart.js` is a build artifact and is **not committed**. Serve the app either from the release output (`dart run build_runner build --release -o web:build`, then serve `build/`) or in dev mode via `dart run build_runner serve web:8080`. Serving `web/` statically without a build will 404 on `main.dart.js`.

## Code Conventions & Common Patterns

**over_react component boilerplate** (used in every game-object file — copy `web/game-objects/hand.dart` as the template):

```dart
import 'package:over_react/over_react.dart';
import '../helpers/common.dart';

part 'hand.over_react.g.dart';

@Factory()
UiFactory<HandProps> Hand = _$Hand;

@Props()
class _$HandProps extends UiProps {}

@State()
class _$HandState extends UiState {}

@Component2()
class HandComponent extends UiStatefulComponent2<HandProps, HandState> {
  get defaultProps => (newProps());
  get initialState => (newState());

  @override
  render() => ...;
}
```

- Generated file `*.over_react.g.dart` is produced by **build_runner** (`dart pub run build_runner`) — never hand-edit it.
- **Naming:**
  - Files: kebab-case (`hand-enemy.dart`).
  - Components: PascalCase class with `Component` suffix (`HandComponent`), exposed as a PascalCase factory variable (`Hand`).
  - Props/state classes: `_$XProps` / `_$XState` (underscore prefix) extending `UiProps` / `UiState`.
- **State management:** `UiStatefulComponent2<Props, State>`; read props via `props.x`, mutate via `state.x` and call `setState()`. In the current code all `_$*State` classes are empty — there is no shared state yet; when adding game state, prefer a shared model object (not yet introduced) over scattering logic in components.
- **CSS classes:** join with `cn('flexbox', 'children-center')` from `web/helpers/common.dart` (up to 4 args, trims). Intent classes come from `web/controls/intent.dart` (`Intent.primary` = `'primary'`).
- **Rendering details:** inline styles are maps (`{'fontSize': '32px'}`), e.g. `(Dom.div()..style = {...})(children)`. Card colors: red for `diamond`/`heart`, black otherwise.
- **Helpers:**
  - `range(int first, [int last])` — `range(6)` = 0..5, `range(6, 14)` = 6..13 (sync generator, `web/helpers/common.dart`).
  - `match(cases)(defaultCase)(key)` — simple lookup with default, used for rank names (`card.dart:48-53`).
- **Error handling / async / DI:** none established yet. Codebase is synchronous, exception-free, and has no DI — keep new code consistent (plain functions, no abstractions unless the feature needs them).

**Lint:** `dart analyze` enforces the **pedantic** lint set (`analysis_options.yaml` includes `package:pedantic/analysis_options.yaml`), with `camel_case_types` and `annotate_overrides` ignored. Keep `dart analyze` clean — CI-less repo means the linter is the only quality gate.

**Commit message convention** (observed in git history): prefix with area code:
- `GM:` game mechanics
- `APP:` application/architecture
- `WRK:` refactoring/work
- `DEV:` development/infra

## Important Files

| File | Role |
|---|---|
| `web/main.dart` | Entry point — mounts `App` into `#react_root` |
| `web/app.dart` | Root component; layout and top-level wiring of game sections |
| `web/game-objects/card.dart` | Card rendering, `powerToName`, `CardIcon`, `CardHidden` |
| `web/game-objects/common.dart` | `CardType` suit constants |
| `web/game-objects/hand.dart`, `deck.dart`, `hand-enemy.dart` | Hand/deck layouts (each renders 6 cards) |
| `web/helpers/common.dart` | `range`, `cn`, `match` helpers |
| `web/index.html` | Host page — note its script/link references to build artifacts |
| `web/css/styles.css` | Main stylesheet (large; most styling lives here) |
| `pubspec.yaml` | SDK constraint + deps (js, over_react) and build tooling |
| `analysis_options.yaml` | Lint configuration (pedantic) |

## Runtime/Tooling Preferences

- **Runtime:** Dart SDK **3.x** (`>=3.0.0 <4.0.0`; 3.14.1 installed on this machine).
- **Package manager:** `pub` (standard; `dart pub get` / `dart run`).
- **No Flutter**, no CI, no shell scripts. Build tooling: `build_web_compilers ^4.10.0` + `build_runner ^2.16.2`. Use the `web:build` output form (`-o web:build`): the bare `-o <dir>` form needs symlink privileges on Windows, the rooted form does not.
- **Editor:** `.vscode/` is empty — no launch configs; run the app via the commands above.

## Testing & QA

- **No test suite exists.** There is no `test/` directory and no `test` dependency in `pubspec.yaml`; `dart test` has nothing to run.
- **QA gate today is `dart analyze`** (pedantic lints). Keep it clean.
- If adding tests: add `test` to dev_dependencies and create `test/` — game logic is currently entangled in component constructors, so extract pure game logic (deck, deal, tricks) into plain Dart classes in `web/game-objects/` before unit-testing it.
- No coverage expectations are defined.

## 💡 Knowledge Base & Lessons Learned

### Build (resolved by Dart 3 migration)

- Standard pipeline restored: `dart run build_runner build --release -o web:build` produces a deployable `build/` directory (no symlinks, no manual copying — the `web:build` root form hoists assets and skips the symlink step that fails on Windows without Developer Mode).
- `web/main.dart.js` and `*.over_react.g.dart` are build artifacts: generated into the build cache / `build/`, never committed.
- The old manual React-file replacement strategy (copying from the pub cache) is obsolete — React bundles now live in `web/js/` and are committed.

### Repository Maintenance

- **Cleanup**: Periodically purge all `.tmp_*` files, `bin/` directory, and temporary server scripts.
- **Browser Cache**: Always use a "Hard Refresh" (`Ctrl+Shift+R`) when updating JS libraries to avoid stale React versions.

### Cleanup List

| Pattern | Reason |
|---|---|
| `.tmp_*` | Temporary test artifacts |
| `bin/` | Debug/diagnostic scripts |
| `.tmp_pkg/` | Temporary package files |
| `.tmp_pktest/` | Temporary test results |
