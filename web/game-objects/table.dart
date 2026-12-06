import 'package:over_react/over_react.dart';
import 'model.dart';
import 'card.dart';

part 'table.over_react.g.dart';

@Factory()
UiFactory<TableProps> Table = _$Table;

@Props()
class _$TableProps extends UiProps {
  List? pairs;
}

@State()
class _$TableState extends UiState {}

@Component2()
class TableComponent extends UiStatefulComponent2<TableProps, TableState> {
  render() => (Dom.div()..className = 'game-table')(
    props.pairs?.map((p) => (Dom.div()..className = 'table-pair'..key = 'pair-${p.attack}')(
      [
        (Card()..suit = p.attack.suit..power = p.attack.power..key = 'atk')(),
        if (p.defense != null) (Card()..suit = p.defense!.suit..power = p.defense!.power..key = 'def'..className = 'table-defense')()
      ]
    )) ?? [],
  );
}
