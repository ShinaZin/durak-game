// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: deprecated_member_use_from_same_package, unnecessary_null_in_if_null_operators, prefer_null_aware_operators
part of 'deck.dart';

// **************************************************************************
// OverReactBuilder (package:over_react/src/builder.dart)
// **************************************************************************

// React component factory implementation.
//
// Registers component implementation and links type meta to builder factory.
final $DeckComponentFactory = registerComponent2(
  () => _$DeckComponent(),
  builderFactory: Deck,
  componentClass: DeckComponent,
  isWrapper: false,
  parentType: null,
  displayName: 'Deck',
);

abstract class _$DeckPropsAccessorsMixin implements _$DeckProps {
  @override
  Map get props;

  /* GENERATED CONSTANTS */

  static const List<PropDescriptor> $props = [];
  static const List<String> $propKeys = [];
}

const PropsMeta _$metaForDeckProps = PropsMeta(
  fields: _$DeckPropsAccessorsMixin.$props,
  keys: _$DeckPropsAccessorsMixin.$propKeys,
);

class DeckProps extends _$DeckProps with _$DeckPropsAccessorsMixin {
  static const PropsMeta meta = _$metaForDeckProps;
}

_$$DeckProps _$Deck([Map backingProps]) => backingProps == null
    ? _$$DeckProps$JsMap(JsBackedMap())
    : _$$DeckProps(backingProps);

// Concrete props implementation.
//
// Implements constructor and backing map, and links up to generated component factory.
abstract class _$$DeckProps extends _$DeckProps
    with _$DeckPropsAccessorsMixin
    implements DeckProps {
  _$$DeckProps._();

  factory _$$DeckProps(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$DeckProps$JsMap(backingMap);
    } else {
      return _$$DeckProps$PlainMap(backingMap);
    }
  }

  /// Let `UiProps` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The `ReactComponentFactory` associated with the component built by this class.
  @override
  ReactComponentFactoryProxy get componentFactory =>
      super.componentFactory ?? $DeckComponentFactory;

  /// The default namespace for the prop getters/setters generated for this class.
  @override
  String get propKeyNamespace => 'DeckProps.';
}

// Concrete props implementation that can be backed by any [Map].
class _$$DeckProps$PlainMap extends _$$DeckProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$DeckProps$PlainMap(Map backingMap)
      : this._props = {},
        super._() {
    this._props = backingMap ?? {};
  }

  /// The backing props map proxied by this class.
  @override
  Map get props => _props;
  Map _props;
}

// Concrete props implementation that can only be backed by [JsMap],
// allowing dart2js to compile more optimal code for key-value pair reads/writes.
class _$$DeckProps$JsMap extends _$$DeckProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$DeckProps$JsMap(JsBackedMap backingMap)
      : this._props = JsBackedMap(),
        super._() {
    this._props = backingMap ?? JsBackedMap();
  }

  /// The backing props map proxied by this class.
  @override
  JsBackedMap get props => _props;
  JsBackedMap _props;
}

abstract class _$DeckStateAccessorsMixin implements _$DeckState {
  @override
  Map get state;

  /* GENERATED CONSTANTS */

  static const List<StateDescriptor> $state = [];
  static const List<String> $stateKeys = [];
}

const StateMeta _$metaForDeckState = StateMeta(
  fields: _$DeckStateAccessorsMixin.$state,
  keys: _$DeckStateAccessorsMixin.$stateKeys,
);

class DeckState extends _$DeckState with _$DeckStateAccessorsMixin {
  static const StateMeta meta = _$metaForDeckState;
}

// Concrete state implementation.
//
// Implements constructor and backing map.
abstract class _$$DeckState extends _$DeckState
    with _$DeckStateAccessorsMixin
    implements DeckState {
  _$$DeckState._();

  factory _$$DeckState(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$DeckState$JsMap(backingMap);
    } else {
      return _$$DeckState$PlainMap(backingMap);
    }
  }

  /// Let `UiState` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;
}

// Concrete state implementation that can be backed by any [Map].
class _$$DeckState$PlainMap extends _$$DeckState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$DeckState$PlainMap(Map backingMap)
      : this._state = {},
        super._() {
    this._state = backingMap ?? {};
  }

  /// The backing state map proxied by this class.
  @override
  Map get state => _state;
  Map _state;
}

// Concrete state implementation that can only be backed by [JsMap],
// allowing dart2js to compile more optimal code for key-value pair reads/writes.
class _$$DeckState$JsMap extends _$$DeckState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$DeckState$JsMap(JsBackedMap backingMap)
      : this._state = JsBackedMap(),
        super._() {
    this._state = backingMap ?? JsBackedMap();
  }

  /// The backing state map proxied by this class.
  @override
  JsBackedMap get state => _state;
  JsBackedMap _state;
}

// Concrete component implementation mixin.
//
// Implements typed props/state factories, defaults `consumedPropKeys` to the keys
// generated for the associated props class.
class _$DeckComponent extends DeckComponent {
  _$$DeckProps$JsMap _cachedTypedProps;

  @override
  _$$DeckProps$JsMap get props => _cachedTypedProps;

  @override
  set props(Map value) {
    assert(
        getBackingMap(value) is JsBackedMap,
        'Component2.props should never be set directly in '
        'production. If this is required for testing, the '
        'component should be rendered within the test. If '
        'that does not have the necessary result, the last '
        'resort is to use typedPropsFactoryJs.');
    super.props = value;
    _cachedTypedProps = typedPropsFactoryJs(getBackingMap(value));
  }

  @override
  _$$DeckProps$JsMap typedPropsFactoryJs(JsBackedMap backingMap) =>
      _$$DeckProps$JsMap(backingMap);

  @override
  _$$DeckProps typedPropsFactory(Map backingMap) => _$$DeckProps(backingMap);

  _$$DeckState$JsMap _cachedTypedState;
  @override
  _$$DeckState$JsMap get state => _cachedTypedState;

  @override
  set state(Map value) {
    assert(
        value is JsBackedMap,
        'Component2.state should only be set via '
        'initialState or setState.');
    super.state = value;
    _cachedTypedState = typedStateFactoryJs(value);
  }

  @override
  _$$DeckState$JsMap typedStateFactoryJs(JsBackedMap backingMap) =>
      _$$DeckState$JsMap(backingMap);

  @override
  _$$DeckState typedStateFactory(Map backingMap) => _$$DeckState(backingMap);

  /// Let `UiComponent` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The default consumed props, taken from _$DeckProps.
  /// Used in `ConsumedProps` if [consumedProps] is not overridden.
  @override
  final List<ConsumedProps> $defaultConsumedProps = const [_$metaForDeckProps];
}
