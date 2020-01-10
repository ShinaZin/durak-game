import 'package:over_react/over_react.dart';

import '../helpers/common.dart';
import 'card.dart';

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

  render() => (Dom.div()..className = cn('flexbox', 'children-center'))(
      range(6).map((key) => (Card()
        ..key = key
        ..hidden = true)()));
}
