import 'package:over_react/over_react.dart';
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
    if (game.phase == GamePhase.gameOver) return;
    var acted = false;
    if (game.playerAttacking && game.phase == GamePhase.attack) {
      acted = game.attack(c);
    } else if (!game.playerAttacking && game.phase == GamePhase.defend) {
      acted = game.defend(c);
    }
    if (acted) {
      _enemyRespond();
      setState(newState());
    }
  }

  void _onPass() {
    if (game.playerAttacking && game.canPass) {
      game.pass();
      _enemyRespond();
      setState(newState());
    }
  }

  void _onTake() {
    if (!game.playerAttacking && game.canTake) {
      game.take();
      _enemyRespond();
      setState(newState());
    }
  }

  void _onRestart() {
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

  @override
  render() {
    return Dom.div()(
      Dom.header()((Dom.a()..className = 'logo')('Durak game'),
        (Dom.a()..className = 'button'..onClick = (e) => _onRestart())('Restart')),
      (Dom.div()..className = 'status-bar')(
        'Trump: ${game.trumpSuit}  |  Deck: ${game.deck.length}  |  Discard: ${game.discardCount}',
        _statusText()),
      (HandEnemy()..count = game.enemyHand.length)(),
      (Table()..pairs = game.table)(),
      (Deck()..count = game.deck.length..trumpSuit = game.trumpSuit)(),
      (Hand()..cards = game.playerHand..onCardClick = _onPlayerCard)(),
      (Dom.div()..className = 'actions')([
        if (game.playerAttacking && game.canPass)
          (Dom.button()..className = 'button'..key = 'pass'..onClick = (e) => _onPass())('Pass'),
        if (!game.playerAttacking && game.canTake)
          (Dom.button()..className = 'button'..key = 'take'..onClick = (e) => _onTake())('Take'),
        if (game.phase == GamePhase.gameOver)
          (Dom.div()..className = 'winner-banner'..key = 'banner')(
            game.winner == 'player' ? 'You win!' : game.winner == 'enemy' ? 'You are the durak!' : 'Draw!'
          ),
      ]),
    );
  }
}
