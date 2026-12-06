Iterable<int> range(int first, [int? last]) sync* {
  if (last != null) {
    for (int i = first; i < last; ++i) {
      yield i;
    }
  } else {
    for (int i = 0; i < first; ++i) {
      yield i;
    }
  }
}

String cn(a, [b, c, d]) {
  return '$a ${b ?? ''} ${c ?? ''} ${d ?? ''}'.trimRight();
}

dynamic match = <K, V>(Map<K, V> cases) => (defaultCase) =>
    (key) => cases.containsKey(key) ? cases[key] : defaultCase;
