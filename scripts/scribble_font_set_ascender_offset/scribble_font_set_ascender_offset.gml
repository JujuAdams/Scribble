// Feather disable all

/// Sets a font's ascender offset, that is, the distance from the top of a line to the top of the
/// tallest glyph.
/// 
/// N.B. This function will **not** adjust the line height, underline, strike-througb or glyphs
///      positions. Please use `scribble_glyph_set()` to do that.
/// 
/// @param font
/// @param value

function scribble_font_set_ascender_offset(_font, _value)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    __ScribbleGetFontData(_fontName).__ascenderOffset = _value;
}