// Feather disable all

function __ScribbleGetFontData(_font)
{
    static _fontDataMap = __ScribbleSystem().__fontDataMap;
    
    var _fontName = __ScribbleEnsureFontName(_font);
    var _data = _fontDataMap[? _fontName];
    if (_data == undefined)
    {
        var _string = $"Font \"{_fontName}\" not recognised";
        
        if (__ScribbleSystem().__gmMightRemoveUnusedAssets)
        {
            _string += "\nThis may mean GameMaker has stripped assets during compile.\n \nThere are two solutions available:\n1. Add the \"scribble\" tag to every asset (font, sprite, sound, etc.) you want to use in Scribble\n    then set `SCRIBBLE_DETECT_MISSING_ASSETS` to `false` to turn off this warning;\n \n2. or untick \"Automatically remove unused assets when compiling\" in Game Options";
        }
        
        __ScribbleError(_string);
    }
    
    return _data;
}