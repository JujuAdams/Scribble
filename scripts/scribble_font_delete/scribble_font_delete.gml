// Feather disable all

/// Deletes a font from Scribble. Great care should be used when calling this function. Any font
/// can be deleted and thus made unusable in Scribble. Generally, this function should only be used
/// on fonts that have been created at runtime (`scribble_font_duplicate()`, `scribble_super_create()`
/// and so on).
/// 
/// @param font

function scribble_font_delete(_font)
{
    var _fontName = __ScribbleEnsureFontName(_font);
    
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    if (not ds_map_exists(_fontDataMap, _fontName)) return;
    
    _fontDataMap[? _fontName].__Destroy();
    ds_map_delete(_fontDataMap, _fontName);
}
