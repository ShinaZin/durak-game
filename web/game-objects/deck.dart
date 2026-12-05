import 'package:over_react/over_react.dart';

import '../helpers/common.dart';
import 'card.dart';

part 'deck.over_react.g.dart';

@Factory()
UiFactory<DeckProps> Deck = _$Deck;

@Props()
class _$DeckProps extends UiProps {}

@State()
class _$DeckState extends UiState {}

@Component2()
class DeckComponent extends UiStatefulComponent2<DeckProps, DeckState> {
  get defaultProps => (newProps());

  get initialState => (newState());

  render() => (Dom.div()
    ..className = cn('flexbox', 'children-center'))(
      (Card()..style = {'margin-right': '0px'})(),
      (Card()
        ..hidden = true
        ..style = {'margin-left': '0px !important'}
      )()
    );
}
