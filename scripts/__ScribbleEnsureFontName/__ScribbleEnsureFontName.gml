/// @param font

function __ScribbleEnsureFontName(_font)
{
    if (is_string(_font))
    {
        return _font;
    }
    else if (is_handle(_font))
    {
        if (asset_get_type(_font) == asset_font)
        {
            return font_get_name(_font);
        }
        else if (asset_get_type(_font) == asset_sprite)
        {
            return sprite_get_name(_font);
        }
        else
        {
            __ScribbleError("You may only set a font using one of the following:\n- Font name as a string\n- Font handle\n- Sprite name as a string (if it has been used to create a spritefont)\n- Sprite handle (if it has been used to create a spritefont)");
        }
    }
    else
    {
        __ScribbleError("Fonts should be specified using their name as a string\nUse <undefined> to not set a new font");
    }
}