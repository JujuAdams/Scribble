// Feather disable all

/// Tests to see if a font has the given character. The character must be passed as a string.
/// 
/// @param font
/// @param character

function scribble_font_has_character(_font, _character)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    return ds_map_exists(__ScribbleGetFontData(_fontName).__glyphsMap, ord(_character));
}
