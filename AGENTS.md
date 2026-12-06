# Repository Guidelines

## Project Overview

Dart web port of the card game **Durak** (Russian trump game). Built with **over_react** (a Dart wrapper around React) and rendered to plain DOM.

- Package: `durak_game` (see `pubspec.yaml`)
- Status: **playable 1v1 vs AI** (podkidnoy durak, 36-card deck): dealing, attacks/defense, take/pass, draw, win/draw detection, restart.
- Created from Stagehand templates; docs and commit messages are in English.

## Architecture & Data Flow

```
web/index.html  → loads web/js/{react,react_dom}.js + main.dart.js (compiled at build time)
        │
web/main.dart  → ReactDOM.render(App()(), querySelector('#react_root'))
        │
web/app.dart   → root AppComponent: owns GameState + EnemyAi, drives the turn loop,
        │        renders header / status bar / HandEnemy / Table / Deck / Hand / action buttons
        │
web/game-objects/ → Card, Deck, Hand, HandEnemy, Table components (props-driven, no game logic)
        ├─ web/game-objects/model.dart → pure-Dart rules: CardData, TablePair, GameState, GamePhase
        ├─ web/game-objects/model/enemy_ai.dart → EnemyAi (chooseAttack / chooseDefense heuristics)
        └─ web/game-objects/common.dart → CardType (suit symbols)
```

- **State model:** `GameState` (in `web/game-objects/model.dart`) is the single source of truth: both hands, draw pile, trump suit, table pairs, discard count, roles, phase (`attack`/`defend`/`gameOver`), winner. `AppComponent` holds the instance in a plain field, mutates it through the model API (`attack`/`defend`/`take`/`pass`), then calls `setState(newState())`. The model is pure Dart (no `dart:html`/over_react) and is unit-tested.
- **Turn loop:** after every player action `AppComponent._enemyRespond()` lets the AI act until control returns to the player (enemy defends immediately; enemy attack sequence runs until it passes or the player must defend).
- **Rendering:** declarative `Dom.div()` trees built in `render()`, reconciled by React. Styling via CSS classes (`web/css/`) joined with the `cn()` helper, plus inline style maps.
- **Input:** card clicks (`Card.onClick` → `Hand.onCardClick` → `_onPlayerCard`), Pass/Take buttons, Restart link.

## Key Directories

| Directory | Purpose |
|---|---|
| `web/` | Entire app: entry point, components, styles, assets |
| `web/game-objects/` | Game UI components (`card.dart`, `deck.dart`, `hand.dart`, `hand-enemy.dart`, `table.dart`) and `CardType` (`common.dart`) |
| `web/game-objects/model.dart` | Pure-Dart game rules: `CardData`, `TablePair`, `GameState`, `GamePhase` (no UI imports) |
| `web/game-objects/model/enemy_ai.dart` | `EnemyAi` — attack/defense card-choice heuristics |
| `web/helpers/` | Shared helpers: `range()`, `cn()`, `match()` (`common.dart`) |
| `web/controls/` | UI intent constants (`intent.dart` — `Intent.primary` etc. are CSS class names) |
| `web/css/` | Stylesheets: `styles.css` (main, ~45 KB), `common.css`, `card.css` — all linked from `index.html` |
| `web/images/` | Card back image (`card.jpg`) |
| `web/js/` | React 16.13.1 JS bundles referenced by `index.html` (committed) |

## Development Commands

Dart SDK 3.x is required (`sdk: '>=3.0.0 <4.0.0'` in `pubspec.yaml`).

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
- **State management:** game state lives in `GameState` (plain Dart, `web/game-objects/model.dart`), held by `AppComponent` in a plain field; components stay props-driven and mutate nothing themselves. After mutating the model, call `setState(newState())` to re-render. All `_$*State` classes are empty — keep it that way; add new game data to the model, not to component state.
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
| `web/app.dart` | Root component; owns `GameState`, turn loop, layout and top-level wiring |
| `web/game-objects/model.dart` | Game rules — single source of truth for game state |
| `web/game-objects/card.dart` | Props-driven card rendering (`suit`/`power`/`hidden`/`onClick`), `powerToName`, `CardIcon`, `CardHidden` |
| `web/game-objects/common.dart` | `CardType` suit constants |
| `web/game-objects/hand.dart`, `deck.dart`, `hand-enemy.dart`, `table.dart` | Props-driven layouts (cards, counts, table pairs come from `GameState` via `AppComponent`) |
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

- **Unit tests:** `test/game_logic_test.dart` (29 tests) covers the rules in `model.dart` and the AI — run `dart test`. The model is pure Dart, so tests run on the VM; import it via relative paths (`../web/game-objects/model.dart`).
- **QA gates:** `dart analyze` (pedantic) + `dart test`. Keep both green.

## 💡 Knowledge Base & Lessons Learned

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
