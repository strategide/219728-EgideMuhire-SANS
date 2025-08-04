class Screen {
  final int width;
  final int height;
  final double doubleWidth;
  final double doubleHeight;

  Screen({
    required this.width,
    required this.height,
  }) : doubleWidth = width.toDouble(),
       doubleHeight = height.toDouble();
}
