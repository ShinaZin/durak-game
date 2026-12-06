import 'package:over_react/over_react.dart';
import '../helpers/common.dart';
import 'card.dart';

part 'deck.over_react.g.dart';

@Factory()
UiFactory<DeckProps> Deck = _$Deck;

@Props()
class _$DeckProps extends UiProps {
  int? count;
  String? trumpSuit;
}

@State()
class _$DeckState extends UiState {}

@Component2()
class DeckComponent extends UiStatefulComponent2<DeckProps, DeckState> {
  render() {
    if ((props.count ?? 0) == 0) {
      return (Dom.div()..className = 'deck-empty')('Deck empty');
    }
    return (Dom.div()..className = 'deck')(
      (Card()..hidden = true)(),
      (Dom.div()..className = 'deck-info')('Trump: ${props.trumpSuit}', Dom.br()(), 'Left: ${props.count}')
    );
  }
}
