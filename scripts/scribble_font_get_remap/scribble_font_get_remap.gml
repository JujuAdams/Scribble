// Feather disable all

/// Returns the remapping for a font. The returned value will be the name of the font as a string.
/// If no remapping is set up then this function will return the original font.
/// 
/// @param originalFont

function scribble_font_get_remap(_originalFont)
{
    var _originalFontName = __ScribbleEnsureFontName(_originalFont);
    return __ScribbleGetFontData(_originalFontName).__remap ?? _originalFontName;
}