import 'package:over_react/over_react.dart';

import '../helpers/common.dart';
import 'card.dart';

part 'hand-enemy.over_react.g.dart';

@Factory()
UiFactory<HandEnemyProps> HandEnemy = _$HandEnemy;

@Props()
class _$HandEnemyProps extends UiProps {}

@State()
class _$HandEnemyState extends UiState {}

@Component2()
class HandEnemyComponent extends UiStatefulComponent2<HandEnemyProps, HandEnemyState> {
  get defaultProps => (newProps());

  get initialState => (newState());

  render() => (Dom.div()
    ..className =
        cn('flexbox', 'children-center'))(range(6).map((key) => (Card()..key = key)()));
}
