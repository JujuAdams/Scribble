// Feather disable all

/// Makes a duplicate of a font. Any font may be specified, including fonts added via the IDE.
/// 
/// @param oldFont
/// @param newFontName

function scribble_font_duplicate(_oldFont, _newFontName)
{
    if (not is_string(_newFontName))
    {
        __ScribbleError($"New font name must be a string (datatype was \"{typeof(_newFontName)}\"");
    }
    
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    if (ds_map_exists(_fontDataMap, _newFontName)) __ScribbleError($"Font \"{_newFontName}\" already exists");
    
    var _oldFontName = __ScribbleEnsureFontName(_oldFont);
    var _oldFontData = __ScribbleGetFontData(_oldFontName);
    
    var _newFontData = new __ScribbleClassFont(_newFontName, ds_grid_width(_oldFontData.__glyphDataGrid), _oldFontData.__renderType, false, _oldFontData.__texelsValid, 0, 0);
    _oldFontData.__CopyTo(_newFontData, true);
    _newFontData.__runtime = true;
}