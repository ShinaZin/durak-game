import 'package:over_react/over_react.dart';
import 'card.dart';
import 'model.dart';

part 'deck.over_react.g.dart';

@Factory()
UiFactory<DeckProps> Deck = _$Deck;

@Props()
class _$DeckProps extends UiProps {
  int? count;
  String? trumpSuit;
  CardData? trumpCard;
}

@State()
class _$DeckState extends UiState {}

@Component2()
class DeckComponent extends UiStatefulComponent2<DeckProps, DeckState> {
  render() {
    final trump = props.trumpCard;
    return (Dom.div()..className = 'deck')([
      (Dom.div()..className = 'trump-slot'..key = 'trump')([
        if (trump != null)
          (Card()..suit = trump.suit..power = trump.power..key = 'card')()
        else
          (Dom.div()..className = 'trump-gone'..key = 'gone')(props.trumpSuit ?? ''),
        (Dom.span()..className = 'slot-label'..key = 'lbl')('Trump'),
      ]),
      (Dom.div()..className = 'deck-pile'..key = 'pile')([
        if ((props.count ?? 0) > 0)
          (Card()..hidden = true..key = 'back')()
        else
          (Dom.div()..className = 'deck-empty'..key = 'empty')('Empty'),
        (Dom.span()..className = 'deck-count'..key = 'cnt')('${props.count ?? 0}'),
      ]),
    ]);
  }
}
