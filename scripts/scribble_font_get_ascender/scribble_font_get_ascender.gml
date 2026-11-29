// Feather disable all

/// Returns a font's ascender, that is, the distance from the top of the tallest glyph to the
/// baseline for the font.
/// 
/// @param font

function scribble_font_get_ascender(_font)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    return __ScribbleGetFontData(_fontName).__ascender;
}