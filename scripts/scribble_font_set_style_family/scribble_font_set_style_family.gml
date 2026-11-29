// Feather disable all

/// Associates four fonts together for use with [r] [b] [i] [bi] font tags. Use `undefined` for
/// any style you don't want to set a font for.
/// 
/// @param regularFont
/// @param boldFont
/// @param italicFont
/// @param boldItalicFont

function scribble_font_set_style_family(_rFont, _bFont, _iFont, _biFont)
{
    var _fontNamesArray = array_create(4, undefined);
    _fontNamesArray[@ 0] = (_rFont  == undefined)? undefined : __ScribbleEnsureFontName(_rFont );
    _fontNamesArray[@ 1] = (_bFont  == undefined)? undefined : __ScribbleEnsureFontName(_bFont );
    _fontNamesArray[@ 2] = (_iFont  == undefined)? undefined : __ScribbleEnsureFontName(_iFont );
    _fontNamesArray[@ 3] = (_biFont == undefined)? undefined : __ScribbleEnsureFontName(_biFont);
    
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    
    var _i = 0;
    repeat(4)
    {
        var _fontName = _fontNamesArray[_i];
        if (_fontName != undefined)
        {
            var _struct = _fontDataMap[? _fontName];
            if (is_struct(_struct))
            {
                with(_struct)
                {
                    __styleRegular    = _fontNamesArray[0];
                    __styleBold       = _fontNamesArray[1];
                    __styleItalic     = _fontNamesArray[2];
                    __styleBoldItalic = _fontNamesArray[3];
                }
            }
        }
        
        _i++;
    }
}
