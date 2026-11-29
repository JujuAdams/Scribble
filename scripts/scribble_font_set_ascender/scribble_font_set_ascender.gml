// Feather disable all

/// Sets a font's ascender, that is, the distance from the top of the tallest glyph to the baseline
/// for the font.
/// 
/// N.B. This function will **not** adjust the line height, underline, strike-througb or glyphs
///      positions. Please use `scribble_glyph_set()` to do that.
/// 
/// @param fontName
/// @param value

function scribble_font_set_ascender(_font, _value)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    __ScribbleGetFontData(_fontName).__ascender = _value;
}