import 'package:over_react/over_react.dart';
import 'game-objects/card.dart';
import 'game-objects/deck.dart';
import 'game-objects/hand-enemy.dart';
import 'game-objects/hand.dart';
import 'helpers/common.dart';

part 'app.over_react.g.dart';

@Factory()
UiFactory<AppProps> App = _$App;

@Props()
class _$AppProps extends UiProps {}

@Component2()
class AppComponent extends UiComponent2<AppProps> {
  @override
  get defaultProps => (newProps());

  @override
  render() => Dom.div()(
    Dom.header()((Dom.a()..className = 'logo')('Durak game'),
      (Dom.a()..className = 'button')('Start'),
      (Dom.a()..className = 'button')('Exit'),
    ),
      Hand()(),
      Deck()(),
      HandEnemy()(),
  );
}
