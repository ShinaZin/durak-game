import 'package:over_react/over_react.dart';
import 'dart:async';
import 'game-objects/model.dart';
import 'game-objects/model/enemy_ai.dart';
import 'game-objects/hand.dart';
import 'game-objects/hand-enemy.dart';
import 'game-objects/deck.dart';
import 'game-objects/table.dart';
import 'helpers/common.dart';

part 'app.over_react.g.dart';

@Factory()
UiFactory<AppProps> App = _$App;

@Props()
class _$AppProps extends UiProps {}

@State()
class _$AppState extends UiState {}

@Component2()
class AppComponent extends UiStatefulComponent2<AppProps, AppState> {
  late GameState game;
  final EnemyAi ai = EnemyAi();
  Timer? _pendingEnemy;

  AppComponent() {
    game = GameState();
  }

  @override
  void componentDidMount() {
    _enemyRespond();
    setState(newState());
  }

  void _enemyRespond() {
    var guard = 0;
    while (game.phase != GamePhase.gameOver && guard++ < 100) {
      if (game.playerAttacking) {
        if (game.phase == GamePhase.defend) {
          final unbeaten = game.table.firstWhere((p) => p.defense == null);
          final d = ai.chooseDefense(game, unbeaten.attack);
          d == null ? game.take() : game.defend(d);
        }
        break;
      } else {
        if (game.phase == GamePhase.attack) {
          final c = ai.chooseAttack(game);
          if (c != null) {
            game.attack(c);
            break;
          }
          if (game.canPass) {
            game.pass();
            continue;
          }
          break;
        }
        break;
      }
    }
  }

  void _onPlayerCard(CardData c) {
    if (_pendingEnemy != null) return; // enemy is mid-response
    if (game.phase == GamePhase.gameOver) return;
    var acted = false;
    if (game.playerAttacking && game.phase == GamePhase.attack) {
      acted = game.attack(c);
    } else if (!game.playerAttacking && game.phase == GamePhase.defend) {
      acted = game.defend(c);
    }
    if (acted) {
      setState(newState());
      _scheduleEnemyRespond();
    }
  }

  void _onPass() {
    if (_pendingEnemy != null) return;
    if (game.playerAttacking && game.canPass) {
      game.pass();
      setState(newState());
      _scheduleEnemyRespond();
    }
  }

  void _onTake() {
    if (_pendingEnemy != null) return;
    if (!game.playerAttacking && game.canTake) {
      game.take();
      setState(newState());
      _scheduleEnemyRespond();
    }
  }

  /// Delays the AI reply so the player's card flight is visible first.
  void _scheduleEnemyRespond() {
    _pendingEnemy = Timer(const Duration(milliseconds: 600), () {
      _pendingEnemy = null;
      _enemyRespond();
      setState(newState());
    });
  }

  void _onRestart() {
    _pendingEnemy?.cancel();
    _pendingEnemy = null;
    game = GameState();
    _enemyRespond();
    setState(newState());
  }

  String _statusText() {
    if (game.phase == GamePhase.gameOver) return '';
    if (game.playerAttacking) {
      return game.phase == GamePhase.attack ? 'Your attack' : 'Enemy defends';
    } else {
      return game.phase == GamePhase.defend ? 'Defend!' : 'Enemy attacks';
    }
  }

  /// Why the player cannot add more attack cards right now, or null if allowed.
  String? get _attackBlockReason {
    if (game.phase != GamePhase.attack || !game.playerAttacking) return null;
    if (game.table.isNotEmpty && game.table.length >= game.attackLimit) {
      return 'Attack limit: defender holds only ${game.defenderHand.length} card(s)';
    }
    return null;
  }

  @override
  render() {
    final playerAttacks = game.playerAttacking && game.phase != GamePhase.gameOver;
    final enemyAttacks = !game.playerAttacking && game.phase != GamePhase.gameOver;
    return (Dom.div()..className = 'game-root')([
      (Dom.header()..key = 'hdr')((Dom.a()..className = 'logo')('Durak game'),
        (Dom.a()..className = 'button'..onClick = (e) => _onRestart())('Restart')),
      (Dom.div()..className = cn('side-area', 'enemy-area', enemyAttacks ? 'attacker' : '')..key = 'enemy')([
        (Dom.div()..className = 'area-label'..key = 'lbl')('Enemy'),
        (HandEnemy()..count = game.enemyHand.length..key = 'hand')(),
      ]),
      (Dom.div()..className = 'middle-row'..key = 'mid')([
        (Dom.div()..className = 'table-wrap'..key = 'tw')(
          (Table()..pairs = game.table..attackerIsPlayer = game.playerAttacking)()),
        (Dom.div()..className = 'deck-wrap'..key = 'dw')(
          (Deck()
            ..count = game.deck.length
            ..trumpSuit = game.trumpSuit
            ..trumpCard = game.deck.isNotEmpty ? game.deck.first : null)()),
      ]),
      (Dom.div()..className = cn('side-area', 'player-area', playerAttacks ? 'attacker' : '')..key = 'player')([
        (Dom.div()..className = 'area-label'..key = 'lbl')('You'),
        (Hand()..cards = game.playerHand..onCardClick = _onPlayerCard..key = 'hand')(),
      ]),
      (Dom.div()..className = 'status-bar'..key = 'status')([
        if (game.phase == GamePhase.gameOver)
          (Dom.span()..className = 'winner-banner'..key = 'banner')(
            game.winner == 'player' ? 'You win!' : game.winner == 'enemy' ? 'You are the durak!' : 'Draw!')
        else
          (Dom.span()..className = 'turn-text'..key = 'turn')(_statusText()),
        if (_attackBlockReason != null)
          (Dom.span()..className = 'limit-hint'..key = 'hint')(_attackBlockReason!),
        if (game.playerAttacking && game.canPass)
          (Dom.button()..className = 'button'..key = 'pass'..onClick = (e) => _onPass())('Pass'),
        if (!game.playerAttacking && game.canTake)
          (Dom.button()..className = 'button'..key = 'take'..onClick = (e) => _onTake())('Take'),
        (Dom.span()..className = 'counters'..key = 'cnt')('Discard: ${game.discardCount}'),
      ]),
    ]);
  }
}
