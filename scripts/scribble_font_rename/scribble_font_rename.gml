// Feather disable all

/// Renames a font within Scribble. Both the old font and the new font must be specified by using
/// their name as a string. Generally speaking, this function should only be used to rename fonts
/// that have been created at runtime (e.g. `scribble_font_duplicate()`, `scribble_super_create()`
/// and so on).
/// 
/// Use this function carefully. You can use this function to rename any font, even those added via
/// the IDE, but this could be confusing and is discouraged.
/// 
/// @param oldFontName
/// @param newFontName

function scribble_font_rename(_oldFontName, _newFontName)
{
    if (not is_string(_oldFontName))
    {
        __ScribbleError($"Old font name must be a string (datatype was \"{typeof(_oldFontName)}\"");
    }
    
    if (not is_string(_newFontName))
    {
        __ScribbleError($"New font name must be a string (datatype was \"{typeof(_newFontName)}\"");
    }
    
    var _data = __ScribbleGetFontData(_oldFontName);
    
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    _fontDataMap[? _newFontName] = _data;
    ds_map_delete(_fontDataMap, _oldFontName);
    
    var _scribbleState = __ScribbleSystem().__state;
    if (_scribbleState.__defaultFontName == _oldFontName)
    {
        _scribbleState.__defaultFontName = _newFontName;
    }
}