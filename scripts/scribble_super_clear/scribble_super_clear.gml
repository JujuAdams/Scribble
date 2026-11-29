// Feather disable all

/// Clears all glyphs from a superfont.
/// 
/// @param superfontName

function scribble_super_clear(_superfontName)
{
    __ScribbleGetFontData(_superfontName).__Clear();
}