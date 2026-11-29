// Feather disable all

/// Creates an empty superfont. You can add glyphs to this new superfont by calling
/// `scribble_super_glyph_copy()` and/or `scribble_super_glyph_copy_all()`.
/// 
/// @param newFontName

function scribble_super_create(_name)
{
    var _fontData = new __ScribbleClassFont(_name, 0, undefined, false, false, 0, 0);
    _fontData.__runtime   = true;
    _fontData.__superfont = true;
}
