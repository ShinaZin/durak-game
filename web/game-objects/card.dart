import 'package:over_react/over_react.dart';

import '../helpers/common.dart';
import 'common.dart';

part 'card.over_react.g.dart';

@Factory()
UiFactory<CardProps> Card = _$Card;

@Props()
class _$CardProps extends UiProps {
  String? suit;
  int? power;
  bool? hidden;
}

@State()
class _$CardState extends UiState {}

@Component2()
class CardComponent extends UiStatefulComponent2<CardProps, CardState> {
  get defaultProps => (newProps()..hidden = false);

  get initialState => (newState());

  CardComponent() {}

  render() => (props.hidden ?? false) ? CardHidden() : (Dom.div()
    ..className = 'game-card'
    ..style = {
      ...?props.style,
      'color': [CardType.diamond, CardType.heart].contains(props.suit ?? '') ? '#E81123' : '#000000'
    }
    ..onClick = props.onClick)(
      CardIcon(props.power ?? 6, props.suit ?? ''),
      (Dom.div()..style = {'fontSize': '32px', 'textAlign': 'center'})(props.suit ?? ''),
      CardIcon(props.power ?? 6, props.suit ?? '', {'transform': 'scale(-1, -1)', 'textAlign': 'left'}),
    );
}

String powerToName(power) => match({
  11: 'J',
  12: 'Q',
  13: 'K',
  14: 'A',
})(power.toString())(power);

CardIcon(power, suite, [style]) => (Dom.div()..style=style)(
  (Dom.div()(powerToName(power))), 
  (Dom.div()..style = {'fontSize': '12px'})(suite)
);

CardHidden() => (Dom.div()..className = 'game-card')(
  (Dom.img()
    ..className = 'allign-vertical-center'
    ..src = 'images/card.jpg'
  )()
);