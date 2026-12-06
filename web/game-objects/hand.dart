import 'package:over_react/over_react.dart';
import '../helpers/common.dart';
import 'model.dart';
import 'card.dart';

part 'hand.over_react.g.dart';

@Factory()
UiFactory<HandProps> Hand = _$Hand;

@Props()
class _$HandProps extends UiProps {
  List? cards;
  Function? onCardClick;
}

@State()
class _$HandState extends UiState {}

@Component2()
class HandComponent extends UiStatefulComponent2<HandProps, HandState> {
  render() {
    final cards = (props.cards ?? []).cast<CardData>();
    return (Dom.div()..className = cn('flexbox', 'children-center'))(
      cards.map((c) => (Card()..suit = c.suit..power = c.power..key = c.toString()..onClick = (e) => props.onCardClick?.call(c))())
    );
  }
}
