// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: deprecated_member_use_from_same_package, unnecessary_null_in_if_null_operators, prefer_null_aware_operators
part of 'hand-enemy.dart';

// **************************************************************************
// OverReactBuilder (package:over_react/src/builder.dart)
// **************************************************************************

// React component factory implementation.
//
// Registers component implementation and links type meta to builder factory.
final $HandEnemyComponentFactory = registerComponent2(
  () => _$HandEnemyComponent(),
  builderFactory: HandEnemy,
  componentClass: HandEnemyComponent,
  isWrapper: false,
  parentType: null,
  displayName: 'HandEnemy',
);

abstract class _$HandEnemyPropsAccessorsMixin implements _$HandEnemyProps {
  @override
  Map get props;

  /* GENERATED CONSTANTS */

  static const List<PropDescriptor> $props = [];
  static const List<String> $propKeys = [];
}

const PropsMeta _$metaForHandEnemyProps = PropsMeta(
  fields: _$HandEnemyPropsAccessorsMixin.$props,
  keys: _$HandEnemyPropsAccessorsMixin.$propKeys,
);

class HandEnemyProps extends _$HandEnemyProps
    with _$HandEnemyPropsAccessorsMixin {
  static const PropsMeta meta = _$metaForHandEnemyProps;
}

_$$HandEnemyProps _$HandEnemy([Map backingProps]) => backingProps == null
    ? _$$HandEnemyProps$JsMap(JsBackedMap())
    : _$$HandEnemyProps(backingProps);

// Concrete props implementation.
//
// Implements constructor and backing map, and links up to generated component factory.
abstract class _$$HandEnemyProps extends _$HandEnemyProps
    with _$HandEnemyPropsAccessorsMixin
    implements HandEnemyProps {
  _$$HandEnemyProps._();

  factory _$$HandEnemyProps(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$HandEnemyProps$JsMap(backingMap);
    } else {
      return _$$HandEnemyProps$PlainMap(backingMap);
    }
  }

  /// Let `UiProps` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The `ReactComponentFactory` associated with the component built by this class.
  @override
  ReactComponentFactoryProxy get componentFactory =>
      super.componentFactory ?? $HandEnemyComponentFactory;

  /// The default namespace for the prop getters/setters generated for this class.
  @override
  String get propKeyNamespace => 'HandEnemyProps.';
}

// Concrete props implementation that can be backed by any [Map].
class _$$HandEnemyProps$PlainMap extends _$$HandEnemyProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandEnemyProps$PlainMap(Map backingMap)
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
class _$$HandEnemyProps$JsMap extends _$$HandEnemyProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandEnemyProps$JsMap(JsBackedMap backingMap)
      : this._props = JsBackedMap(),
        super._() {
    this._props = backingMap ?? JsBackedMap();
  }

  /// The backing props map proxied by this class.
  @override
  JsBackedMap get props => _props;
  JsBackedMap _props;
}

abstract class _$HandEnemyStateAccessorsMixin implements _$HandEnemyState {
  @override
  Map get state;

  /* GENERATED CONSTANTS */

  static const List<StateDescriptor> $state = [];
  static const List<String> $stateKeys = [];
}

const StateMeta _$metaForHandEnemyState = StateMeta(
  fields: _$HandEnemyStateAccessorsMixin.$state,
  keys: _$HandEnemyStateAccessorsMixin.$stateKeys,
);

class HandEnemyState extends _$HandEnemyState
    with _$HandEnemyStateAccessorsMixin {
  static const StateMeta meta = _$metaForHandEnemyState;
}

// Concrete state implementation.
//
// Implements constructor and backing map.
abstract class _$$HandEnemyState extends _$HandEnemyState
    with _$HandEnemyStateAccessorsMixin
    implements HandEnemyState {
  _$$HandEnemyState._();

  factory _$$HandEnemyState(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$HandEnemyState$JsMap(backingMap);
    } else {
      return _$$HandEnemyState$PlainMap(backingMap);
    }
  }

  /// Let `UiState` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;
}

// Concrete state implementation that can be backed by any [Map].
class _$$HandEnemyState$PlainMap extends _$$HandEnemyState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandEnemyState$PlainMap(Map backingMap)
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
class _$$HandEnemyState$JsMap extends _$$HandEnemyState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandEnemyState$JsMap(JsBackedMap backingMap)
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
class _$HandEnemyComponent extends HandEnemyComponent {
  _$$HandEnemyProps$JsMap _cachedTypedProps;

  @override
  _$$HandEnemyProps$JsMap get props => _cachedTypedProps;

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
  _$$HandEnemyProps$JsMap typedPropsFactoryJs(JsBackedMap backingMap) =>
      _$$HandEnemyProps$JsMap(backingMap);

  @override
  _$$HandEnemyProps typedPropsFactory(Map backingMap) =>
      _$$HandEnemyProps(backingMap);

  _$$HandEnemyState$JsMap _cachedTypedState;
  @override
  _$$HandEnemyState$JsMap get state => _cachedTypedState;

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
  _$$HandEnemyState$JsMap typedStateFactoryJs(JsBackedMap backingMap) =>
      _$$HandEnemyState$JsMap(backingMap);

  @override
  _$$HandEnemyState typedStateFactory(Map backingMap) =>
      _$$HandEnemyState(backingMap);

  /// Let `UiComponent` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The default consumed props, taken from _$HandEnemyProps.
  /// Used in `ConsumedProps` if [consumedProps] is not overridden.
  @override
  final List<ConsumedProps> $defaultConsumedProps = const [
    _$metaForHandEnemyProps
  ];
}
