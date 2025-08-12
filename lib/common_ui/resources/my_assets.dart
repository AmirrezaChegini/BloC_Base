class MyAssets {
  static const MyAssets _i = MyAssets._internal();
  const MyAssets._internal();
  factory MyAssets() => _i;

  static const String sample = 'assets/image/sample.png';
}