// Feather disable all

/// Returns a font's ascender offset, that is, the distance from the top of a line to the top of
/// the tallest glyph.
/// 
/// @param font

function scribble_font_get_ascender_offset(_font)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    return __ScribbleGetFontData(_fontName).__ascenderOffset;
}