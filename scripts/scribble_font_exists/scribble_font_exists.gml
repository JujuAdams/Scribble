// Feather disable all

/// Returns if a font exists and is availble for use with Scribble.
/// 
/// @param font

function scribble_font_exists(_font)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    return ds_map_exists(_fontDataMap, _fontName);
}
