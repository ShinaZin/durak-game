// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: deprecated_member_use_from_same_package, unnecessary_null_in_if_null_operators, prefer_null_aware_operators
part of 'card.dart';

// **************************************************************************
// OverReactBuilder (package:over_react/src/builder.dart)
// **************************************************************************

// React component factory implementation.
//
// Registers component implementation and links type meta to builder factory.
final $CardComponentFactory = registerComponent2(
  () => _$CardComponent(),
  builderFactory: Card,
  componentClass: CardComponent,
  isWrapper: false,
  parentType: null,
  displayName: 'Card',
);

abstract class _$CardPropsAccessorsMixin implements _$CardProps {
  @override
  Map get props;

  /// <!-- Generated from [_$CardProps.hidden] -->
  @override
  bool get hidden =>
      props[_$key__hidden___$CardProps] ??
      null; // Add ` ?? null` to workaround DDC bug: <https://github.com/dart-lang/sdk/issues/36052>;
  /// <!-- Generated from [_$CardProps.hidden] -->
  @override
  set hidden(bool value) => props[_$key__hidden___$CardProps] = value;
  /* GENERATED CONSTANTS */
  static const PropDescriptor _$prop__hidden___$CardProps =
      PropDescriptor(_$key__hidden___$CardProps);
  static const String _$key__hidden___$CardProps = 'CardProps.hidden';

  static const List<PropDescriptor> $props = [_$prop__hidden___$CardProps];
  static const List<String> $propKeys = [_$key__hidden___$CardProps];
}

const PropsMeta _$metaForCardProps = PropsMeta(
  fields: _$CardPropsAccessorsMixin.$props,
  keys: _$CardPropsAccessorsMixin.$propKeys,
);

class CardProps extends _$CardProps with _$CardPropsAccessorsMixin {
  static const PropsMeta meta = _$metaForCardProps;
}

_$$CardProps _$Card([Map backingProps]) => backingProps == null
    ? _$$CardProps$JsMap(JsBackedMap())
    : _$$CardProps(backingProps);

// Concrete props implementation.
//
// Implements constructor and backing map, and links up to generated component factory.
abstract class _$$CardProps extends _$CardProps
    with _$CardPropsAccessorsMixin
    implements CardProps {
  _$$CardProps._();

  factory _$$CardProps(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$CardProps$JsMap(backingMap);
    } else {
      return _$$CardProps$PlainMap(backingMap);
    }
  }

  /// Let `UiProps` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The `ReactComponentFactory` associated with the component built by this class.
  @override
  ReactComponentFactoryProxy get componentFactory =>
      super.componentFactory ?? $CardComponentFactory;

  /// The default namespace for the prop getters/setters generated for this class.
  @override
  String get propKeyNamespace => 'CardProps.';
}

// Concrete props implementation that can be backed by any [Map].
class _$$CardProps$PlainMap extends _$$CardProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$CardProps$PlainMap(Map backingMap)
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
class _$$CardProps$JsMap extends _$$CardProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$CardProps$JsMap(JsBackedMap backingMap)
      : this._props = JsBackedMap(),
        super._() {
    this._props = backingMap ?? JsBackedMap();
  }

  /// The backing props map proxied by this class.
  @override
  JsBackedMap get props => _props;
  JsBackedMap _props;
}

abstract class _$CardStateAccessorsMixin implements _$CardState {
  @override
  Map get state;

  /* GENERATED CONSTANTS */

  static const List<StateDescriptor> $state = [];
  static const List<String> $stateKeys = [];
}

const StateMeta _$metaForCardState = StateMeta(
  fields: _$CardStateAccessorsMixin.$state,
  keys: _$CardStateAccessorsMixin.$stateKeys,
);

class CardState extends _$CardState with _$CardStateAccessorsMixin {
  static const StateMeta meta = _$metaForCardState;
}

// Concrete state implementation.
//
// Implements constructor and backing map.
abstract class _$$CardState extends _$CardState
    with _$CardStateAccessorsMixin
    implements CardState {
  _$$CardState._();

  factory _$$CardState(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$CardState$JsMap(backingMap);
    } else {
      return _$$CardState$PlainMap(backingMap);
    }
  }

  /// Let `UiState` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;
}

// Concrete state implementation that can be backed by any [Map].
class _$$CardState$PlainMap extends _$$CardState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$CardState$PlainMap(Map backingMap)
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
class _$$CardState$JsMap extends _$$CardState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$CardState$JsMap(JsBackedMap backingMap)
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
class _$CardComponent extends CardComponent {
  _$$CardProps$JsMap _cachedTypedProps;

  @override
  _$$CardProps$JsMap get props => _cachedTypedProps;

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
  _$$CardProps$JsMap typedPropsFactoryJs(JsBackedMap backingMap) =>
      _$$CardProps$JsMap(backingMap);

  @override
  _$$CardProps typedPropsFactory(Map backingMap) => _$$CardProps(backingMap);

  _$$CardState$JsMap _cachedTypedState;
  @override
  _$$CardState$JsMap get state => _cachedTypedState;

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
  _$$CardState$JsMap typedStateFactoryJs(JsBackedMap backingMap) =>
      _$$CardState$JsMap(backingMap);

  @override
  _$$CardState typedStateFactory(Map backingMap) => _$$CardState(backingMap);

  /// Let `UiComponent` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The default consumed props, taken from _$CardProps.
  /// Used in `ConsumedProps` if [consumedProps] is not overridden.
  @override
  final List<ConsumedProps> $defaultConsumedProps = const [_$metaForCardProps];
}
