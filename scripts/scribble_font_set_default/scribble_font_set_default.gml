// Feather disable all

/// Sets the default font to use for Scribble text elements
/// 
/// @param font

function scribble_font_set_default(_font)
{
    static _scribbleState = __ScribbleSystem().__state;
    
    var _fontName = __ScribbleEnsureFontName(_font);
    if (SCRIBBLE_VERBOSE && (_scribbleState.__defaultFontName == undefined)) __ScribbleTrace($"Setting default font to \"{_fontName}\"");
    _scribbleState.__defaultFontName = _fontName;
}