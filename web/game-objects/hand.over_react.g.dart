// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: deprecated_member_use_from_same_package, unnecessary_null_in_if_null_operators, prefer_null_aware_operators
part of 'hand.dart';

// **************************************************************************
// OverReactBuilder (package:over_react/src/builder.dart)
// **************************************************************************

// React component factory implementation.
//
// Registers component implementation and links type meta to builder factory.
final $HandComponentFactory = registerComponent2(
  () => _$HandComponent(),
  builderFactory: Hand,
  componentClass: HandComponent,
  isWrapper: false,
  parentType: null,
  displayName: 'Hand',
);

abstract class _$HandPropsAccessorsMixin implements _$HandProps {
  @override
  Map get props;

  /* GENERATED CONSTANTS */

  static const List<PropDescriptor> $props = [];
  static const List<String> $propKeys = [];
}

const PropsMeta _$metaForHandProps = PropsMeta(
  fields: _$HandPropsAccessorsMixin.$props,
  keys: _$HandPropsAccessorsMixin.$propKeys,
);

class HandProps extends _$HandProps with _$HandPropsAccessorsMixin {
  static const PropsMeta meta = _$metaForHandProps;
}

_$$HandProps _$Hand([Map backingProps]) => backingProps == null
    ? _$$HandProps$JsMap(JsBackedMap())
    : _$$HandProps(backingProps);

// Concrete props implementation.
//
// Implements constructor and backing map, and links up to generated component factory.
abstract class _$$HandProps extends _$HandProps
    with _$HandPropsAccessorsMixin
    implements HandProps {
  _$$HandProps._();

  factory _$$HandProps(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$HandProps$JsMap(backingMap);
    } else {
      return _$$HandProps$PlainMap(backingMap);
    }
  }

  /// Let `UiProps` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The `ReactComponentFactory` associated with the component built by this class.
  @override
  ReactComponentFactoryProxy get componentFactory =>
      super.componentFactory ?? $HandComponentFactory;

  /// The default namespace for the prop getters/setters generated for this class.
  @override
  String get propKeyNamespace => 'HandProps.';
}

// Concrete props implementation that can be backed by any [Map].
class _$$HandProps$PlainMap extends _$$HandProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandProps$PlainMap(Map backingMap)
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
class _$$HandProps$JsMap extends _$$HandProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandProps$JsMap(JsBackedMap backingMap)
      : this._props = JsBackedMap(),
        super._() {
    this._props = backingMap ?? JsBackedMap();
  }

  /// The backing props map proxied by this class.
  @override
  JsBackedMap get props => _props;
  JsBackedMap _props;
}

abstract class _$HandStateAccessorsMixin implements _$HandState {
  @override
  Map get state;

  /* GENERATED CONSTANTS */

  static const List<StateDescriptor> $state = [];
  static const List<String> $stateKeys = [];
}

const StateMeta _$metaForHandState = StateMeta(
  fields: _$HandStateAccessorsMixin.$state,
  keys: _$HandStateAccessorsMixin.$stateKeys,
);

class HandState extends _$HandState with _$HandStateAccessorsMixin {
  static const StateMeta meta = _$metaForHandState;
}

// Concrete state implementation.
//
// Implements constructor and backing map.
abstract class _$$HandState extends _$HandState
    with _$HandStateAccessorsMixin
    implements HandState {
  _$$HandState._();

  factory _$$HandState(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$HandState$JsMap(backingMap);
    } else {
      return _$$HandState$PlainMap(backingMap);
    }
  }

  /// Let `UiState` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;
}

// Concrete state implementation that can be backed by any [Map].
class _$$HandState$PlainMap extends _$$HandState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandState$PlainMap(Map backingMap)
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
class _$$HandState$JsMap extends _$$HandState {
  // This initializer of `_state` to an empty map, as well as the reassignment
  // of `_state` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$HandState$JsMap(JsBackedMap backingMap)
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
class _$HandComponent extends HandComponent {
  _$$HandProps$JsMap _cachedTypedProps;

  @override
  _$$HandProps$JsMap get props => _cachedTypedProps;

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
  _$$HandProps$JsMap typedPropsFactoryJs(JsBackedMap backingMap) =>
      _$$HandProps$JsMap(backingMap);

  @override
  _$$HandProps typedPropsFactory(Map backingMap) => _$$HandProps(backingMap);

  _$$HandState$JsMap _cachedTypedState;
  @override
  _$$HandState$JsMap get state => _cachedTypedState;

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
  _$$HandState$JsMap typedStateFactoryJs(JsBackedMap backingMap) =>
      _$$HandState$JsMap(backingMap);

  @override
  _$$HandState typedStateFactory(Map backingMap) => _$$HandState(backingMap);

  /// Let `UiComponent` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The default consumed props, taken from _$HandProps.
  /// Used in `ConsumedProps` if [consumedProps] is not overridden.
  @override
  final List<ConsumedProps> $defaultConsumedProps = const [_$metaForHandProps];
}
