enum GlyphType {
  star('*'),
  dust('.'),
  core('@'),
  obstacle('#'),
  positive('+'),
  negative('-'),
  neutral('o'),
  wave('~');

  const GlyphType(this.symbol);
  final String symbol;
}
