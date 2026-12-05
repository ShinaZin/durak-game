// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: deprecated_member_use_from_same_package, unnecessary_null_in_if_null_operators, prefer_null_aware_operators
part of 'app.dart';

// **************************************************************************
// OverReactBuilder (package:over_react/src/builder.dart)
// **************************************************************************

// React component factory implementation.
//
// Registers component implementation and links type meta to builder factory.
final $AppComponentFactory = registerComponent2(
  () => _$AppComponent(),
  builderFactory: App,
  componentClass: AppComponent,
  isWrapper: false,
  parentType: null,
  displayName: 'App',
);

abstract class _$AppPropsAccessorsMixin implements _$AppProps {
  @override
  Map get props;

  /* GENERATED CONSTANTS */

  static const List<PropDescriptor> $props = [];
  static const List<String> $propKeys = [];
}

const PropsMeta _$metaForAppProps = PropsMeta(
  fields: _$AppPropsAccessorsMixin.$props,
  keys: _$AppPropsAccessorsMixin.$propKeys,
);

class AppProps extends _$AppProps with _$AppPropsAccessorsMixin {
  static const PropsMeta meta = _$metaForAppProps;
}

_$$AppProps _$App([Map backingProps]) => backingProps == null
    ? _$$AppProps$JsMap(JsBackedMap())
    : _$$AppProps(backingProps);

// Concrete props implementation.
//
// Implements constructor and backing map, and links up to generated component factory.
abstract class _$$AppProps extends _$AppProps
    with _$AppPropsAccessorsMixin
    implements AppProps {
  _$$AppProps._();

  factory _$$AppProps(Map backingMap) {
    if (backingMap == null || backingMap is JsBackedMap) {
      return _$$AppProps$JsMap(backingMap);
    } else {
      return _$$AppProps$PlainMap(backingMap);
    }
  }

  /// Let `UiProps` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The `ReactComponentFactory` associated with the component built by this class.
  @override
  ReactComponentFactoryProxy get componentFactory =>
      super.componentFactory ?? $AppComponentFactory;

  /// The default namespace for the prop getters/setters generated for this class.
  @override
  String get propKeyNamespace => 'AppProps.';
}

// Concrete props implementation that can be backed by any [Map].
class _$$AppProps$PlainMap extends _$$AppProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$AppProps$PlainMap(Map backingMap)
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
class _$$AppProps$JsMap extends _$$AppProps {
  // This initializer of `_props` to an empty map, as well as the reassignment
  // of `_props` in the constructor body is necessary to work around a DDC bug: https://github.com/dart-lang/sdk/issues/36217
  _$$AppProps$JsMap(JsBackedMap backingMap)
      : this._props = JsBackedMap(),
        super._() {
    this._props = backingMap ?? JsBackedMap();
  }

  /// The backing props map proxied by this class.
  @override
  JsBackedMap get props => _props;
  JsBackedMap _props;
}

// Concrete component implementation mixin.
//
// Implements typed props/state factories, defaults `consumedPropKeys` to the keys
// generated for the associated props class.
class _$AppComponent extends AppComponent {
  _$$AppProps$JsMap _cachedTypedProps;

  @override
  _$$AppProps$JsMap get props => _cachedTypedProps;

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
  _$$AppProps$JsMap typedPropsFactoryJs(JsBackedMap backingMap) =>
      _$$AppProps$JsMap(backingMap);

  @override
  _$$AppProps typedPropsFactory(Map backingMap) => _$$AppProps(backingMap);

  /// Let `UiComponent` internals know that this class has been generated.
  @override
  bool get $isClassGenerated => true;

  /// The default consumed props, taken from _$AppProps.
  /// Used in `ConsumedProps` if [consumedProps] is not overridden.
  @override
  final List<ConsumedProps> $defaultConsumedProps = const [_$metaForAppProps];
}
