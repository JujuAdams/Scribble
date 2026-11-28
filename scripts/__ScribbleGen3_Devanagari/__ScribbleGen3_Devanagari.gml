// Feather disable all
#macro __SCRIBBLE_PARSER_INSERT_NUKTA  ds_grid_set_grid_region(_tempGrid, _glyphGrid, _i+1, 0, _glyphCount+3, __SCRIBBLE_GEN_GLYPH_SIZE, 0, 0);\
                                       ds_grid_set_grid_region(_glyphGrid, _tempGrid, 0, 0, _glyphCount+3 - _i, __SCRIBBLE_GEN_GLYPH_SIZE, _i+2, 0);\
                                       \
                                       ++_i;\
                                       ++_glyphCount;\
                                       \
                                       _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = 0x093C;\ //Nukta
                                       _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];


function __ScribbleGen3_Devanagari()
{
    //Avoid this mess if we can
    if (not __hasDevanagari) exit;
    
    static _krutidevLookupMap      = __ScribbleSystem().__krutidevLookupMap;
    static _krutidevMatraLookupMap = __ScribbleSystem().__krutidevMatraLookupMap;
    
    static _generatorState = __ScribbleSystem().__generatorState;
    with(_generatorState)
    {
        var _glyphGrid    = __glyphGrid;
        var _controlArray = __controlArray;
        var _tempGrid     = __tempGrid2;
        var _glyphCount   = _generatorState.__glyphCount;
    }
    
    //Glyph count includes the terminating null. We don't need that for Krutidev conversion
    --_glyphCount;
    
    //Pad the end because we'll need to read beyond the end of the string during the final find-replace
    //We pad with 0xFFFF to avoid accidentally making incorrect substring matches later
    _glyphGrid[# _glyphCount,   __SCRIBBLE_GEN_GLYPH_UNICODE] = 0xFFFF;
    _glyphGrid[# _glyphCount+1, __SCRIBBLE_GEN_GLYPH_UNICODE] = 0xFFFF;
    _glyphGrid[# _glyphCount+2, __SCRIBBLE_GEN_GLYPH_UNICODE] = 0xFFFF;
    _glyphGrid[# _glyphCount+3, __SCRIBBLE_GEN_GLYPH_UNICODE] = 0xFFFF;
    
    
    
    #region Transform quotes and split up nukta ligatures
    
    var _inSingleQuote = false;
    var _inDoubleQuote = false;
    var _i = 0;
    repeat(_glyphCount)
    {
        switch(_glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE])
        {
            //Set up alternating single quote marks
            case ord("'"):
                _inSingleQuote = not _inSingleQuote;
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = __SCRIBBLE_DEVANAGARI_OFFSET + (_inSingleQuote? ord("^") : ord("*"));
            break;
            
            //Set up alternating double quote marks
            case ord("\""):
                _inDoubleQuote = not _inDoubleQuote;
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = __SCRIBBLE_DEVANAGARI_OFFSET + (_inDoubleQuote? ord("ß") : ord("Þ"));
            break;
            
            //Split up nukta ligatures into their componant parts
            //TODO - Convert to hex and add comments
            case ord("ऩ"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("न");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ऱ"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("र");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("क़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("क");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ख़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("ख");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ग़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("ग");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ज़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("ज");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ड़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("ड");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("ढ़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("ढ");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("फ़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("फ");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
            
            case ord("य़"):
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = ord("य");
                __SCRIBBLE_PARSER_INSERT_NUKTA
            break;
        }
        
        ++_i;
    }
    
    #endregion
    
    
    
    #region Reposition ि  to the front of the word and replace it with an "f"
    
    //TODO - Log where ि  is found during the nukta ligature sweep
    var _i = 1; //Start at the second char because we don't care if the string starts with 0x093F (Vowel Sign I)
    repeat(_glyphCount-1)
    {
        var _char = _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE];
        if (_char == ord("ि"))
        {
            var _oldPos = _i;
            var _newPos = _i-1;
            
            var _j = _newPos - 1;
            while(_j >= 0)
            {
                var _prevChar = _glyphGrid[# _j, __SCRIBBLE_GEN_GLYPH_UNICODE];
                if (_prevChar == 0x094D)
                {
                    //If we find a virama behind us keep tracking backwards
                    //We go two indexes backwards because virama (should) always follows another character
                    _newPos = _j-1;
                    _j -= 2;
                }
                else if (_prevChar == 0x093C) 
                {
                    //Skip over nukta
                    --_j;
                }
                else
                {
                    break;
                }
            }
            
            //Copy everything from the start of the subtring (where ि  will go) to the end (which is where ि  currently is)
            ds_grid_set_grid_region(_tempGrid, _glyphGrid, _newPos, 0, _oldPos-1, __SCRIBBLE_GEN_GLYPH_SIZE, 0, 0);
            
            //Then copy that back into the glyph grid, but one character forwards
            ds_grid_set_grid_region(_glyphGrid, _tempGrid, 0, 0, _oldPos-1 - _newPos, __SCRIBBLE_GEN_GLYPH_SIZE, _newPos+1, 0);
            
            //Insert ि  (encoded in Krutidev as f) into its new position
            _glyphGrid[# _newPos, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = __SCRIBBLE_DEVANAGARI_OFFSET + ord("f");
            _glyphGrid[# _newPos, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _newPos+1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];
        }
        
        ++_i;
    }
    
    #endregion
    
    
    
    #region Move र् (ra + virama) after matras
    
    //Using a for-loop here as _glyphCount may change
    for(var _i = 0; _i < _glyphCount; ++_i)
    {
        //TODO - Log where ra-virama is found during the nukta ligature sweep
        if ((_glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] == ord("र")) && (_glyphGrid[# _i+1, __SCRIBBLE_GEN_GLYPH_UNICODE] == 0x094D)) //Ra followed by virama
        {
            var _newPosition = _i + 2;
            
            //If the character after the probable position for ra+virama is a matra, keep searching right
            var _charRight = _glyphGrid[# _newPosition+1, __SCRIBBLE_GEN_GLYPH_UNICODE];
            while(ds_map_exists(_krutidevMatraLookupMap, _charRight))
            {
                _newPosition++;
                _charRight = _glyphGrid[# _newPosition+1, __SCRIBBLE_GEN_GLYPH_UNICODE];
            }
            
            var _copyCount = 1 + _newPosition - (_i+2)
            
            //Copy everything after the ra-virama position into the temp buffer
            //We're going to copy that back into the glyph grid in two stages
            ds_grid_set_grid_region(_tempGrid, _glyphGrid, _i+2, 0, _glyphCount-1 + 4, __SCRIBBLE_GEN_GLYPH_SIZE, _i+2, 0);
            
            //First copy: Move the gylphs between the old position and the new position back two slots
            //            This effective deletes the old ra+virama position
            ds_grid_set_grid_region(_glyphGrid, _tempGrid, _i+2, 0, _newPosition, __SCRIBBLE_GEN_GLYPH_SIZE, _i, 0);
            
            //Insert the new ra+virama combined character. Krutidev handles this as a single glyph (encoded as Z)
            _glyphGrid[# _i + _copyCount, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = __SCRIBBLE_DEVANAGARI_OFFSET + ord("Z");
            _glyphGrid[# _i + _copyCount, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _copyCount-1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];
            
            //Second copy: Place the remainder of the glyphs after ra+virama
            ds_grid_set_grid_region(_glyphGrid, _tempGrid, _newPosition+1, 0, _glyphCount+3, __SCRIBBLE_GEN_GLYPH_SIZE, _i + _copyCount + 1, 0);
            
            //Overall this reduces the total number of glyphs by one since we're replace ra + virama with a single Z
            --_glyphCount;
        }
    }
    
    #endregion
    
    
    
    #region Perform bulk find-replace
    
    //Create a 64-bit minibuffer
    //Fortunately all the characters we're looking for fit into 16 bits and we only need to look for 4 at a time
    var _oneChar   = 0x0000;
    var _twoChar   =              ((_glyphGrid[# 0, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 16);
    var _threeChar = _twoChar   | ((_glyphGrid[# 1, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 32);
    var _fourChar  = _threeChar | ((_glyphGrid[# 2, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 48);
    
    //Using a for-loop here as _glyphCount may change
    for(var _i = 0; _i < _glyphCount; ++_i;)
    {
        _oneChar   = _twoChar   >> 16;
        _twoChar   = _threeChar >> 16;
        _threeChar = (_fourChar & 0x7FFFFFFFFFFFFFFF) >> 16; //Ensure the top bit is 0 so we get zeroes across the LHS
        _fourChar  = _threeChar | ((_glyphGrid[# _i+3, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 48);
        
        //Try to find a matching substring
        var _foundLength = 4;
        var _replacementArray = _krutidevLookupMap[? _fourChar];
        
        if (_replacementArray == undefined)
        {
            _foundLength = 3;
            _replacementArray = _krutidevLookupMap[? _threeChar];
            
            if (_replacementArray == undefined)
            {
                _foundLength = 2;
                _replacementArray = _krutidevLookupMap[? _twoChar];
                
                if (_replacementArray == undefined)
                {
                    _foundLength = 1;
                    _replacementArray = _krutidevLookupMap[? _oneChar];
                }
            }
        }
        
        //Perform a character replacement if we found any matching substring
        if (_replacementArray != undefined)
        {
            var _replacementLength = array_length(_replacementArray);
            
            if ((_foundLength == 1) && (_replacementLength == 1))
            {
                //Shortcut for the most common replacement operation
                _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE] = __SCRIBBLE_DEVANAGARI_OFFSET + _replacementArray[0];
            }
            else
            {
                //Heavyweight general replacement code... we want to avoid as many delete/insert commands as possible
                
                //Overwrite as much data as possible. This reduces ds_grid_set_grid_region() calls
                var _copyCount = min(_foundLength, _replacementLength);
                var _j = 0;
                repeat(_copyCount)
                {
                    _glyphGrid[# _i + _j, __SCRIBBLE_GEN_GLYPH_UNICODE] = __SCRIBBLE_DEVANAGARI_OFFSET + _replacementArray[_j];
                    ++_j;
                }
                
                if (_foundLength > _replacementLength)
                {
                    //If we're replacing with fewer characters than we found then we need to delete some characters
                    var _copyStart = _i + _copyCount + _foundLength - _replacementLength;
                    var _copyLength = _glyphCount - _copyStart;
                    
                    ds_grid_set_grid_region(_tempGrid, _glyphGrid, _copyStart, 0, _glyphCount, __SCRIBBLE_GEN_GLYPH_SIZE, 0, 0);
                    ds_grid_set_grid_region(_glyphGrid, _tempGrid, 0, 0, _copyLength, __SCRIBBLE_GEN_GLYPH_SIZE, _i + _copyCount, 0);
                }
                else if (_foundLength < _replacementLength)
                {
                    //Otherwise, we're adding characters to the array so we have to insert some characters into the output grid
                    
                    var _insertPos = _i + _copyCount;
                    ds_grid_set_grid_region(_tempGrid, _glyphGrid, _insertPos, 0, _glyphCount, __SCRIBBLE_GEN_GLYPH_SIZE, 0, 0);
                    ds_grid_set_grid_region(_glyphGrid, _tempGrid, 0, 0, _glyphCount - _insertPos, __SCRIBBLE_GEN_GLYPH_SIZE, _insertPos + (_replacementLength - _foundLength), 0);
                    
                    if (_replacementLength - _foundLength == 1)
                    {
                        //Adding one character
                        _glyphGrid[# _insertPos, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = __SCRIBBLE_DEVANAGARI_OFFSET + _replacementArray[_replacementLength-1];
                        _glyphGrid[# _insertPos, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _insertPos-1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];
                    }
                    else if (_replacementLength - _foundLength == 2)
                    {
                        //Adding two characters
                        _glyphGrid[# _insertPos, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = __SCRIBBLE_DEVANAGARI_OFFSET + _replacementArray[_replacementLength-2];
                        _glyphGrid[# _insertPos, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _insertPos-1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];
                        
                        _glyphGrid[# _insertPos+1, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = __SCRIBBLE_DEVANAGARI_OFFSET + _replacementArray[_replacementLength-1];
                        _glyphGrid[# _insertPos+1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = _glyphGrid[# _insertPos-1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT];
                    }
                    else
                    {
                        __ScribbleError("Devanagari substring insertion length > 2. Please report this error");
                    }
                }
                
                _i          += _replacementLength - 1; //Off-by-one to account for ++_i in the for-loop
                _glyphCount += _replacementLength - _foundLength;
                
                //Recalculate our minibuffer since we've messed around with the array a lot
                _twoChar   =              ((_glyphGrid[# _i+1, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 16);
                _threeChar = _twoChar   | ((_glyphGrid[# _i+2, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 32);
                _fourChar  = _threeChar | ((_glyphGrid[# _i+3, __SCRIBBLE_GEN_GLYPH_UNICODE] & 0xFFFF) << 48);
            }
        }
    }
    
    #endregion
    
    
    
    #region Copy data across for all the Krutidev characters we've just inserted
    
    var _controlIndex = 0;
    
    var _fontName          = undefined;
    var _fontGlyphsMap     = undefined;
    var _fontGlyphDataGrid = undefined;
    
    var _i = 0;
    repeat(_glyphCount)
    {
        var _controlDelta = _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] - _controlIndex;
        repeat(_controlDelta)
        {
            if (_controlArray[_controlIndex].__type == __SCRIBBLE_GEN_CONTROL_TYPE_FONT)
            {
                var _fontName          = _controlArray[_controlIndex].__fontName;
                var _fontData          = __ScribbleGetFontData(_fontName);
                var _fontGlyphDataGrid = _fontData.__glyphDataGrid;
                var _fontGlyphsMap     = _fontData.__glyphsMap;
            }
            
            _controlIndex++;
        }
        
        var _foundGlyph = _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE];
        if (_foundGlyph == 0xFFFF)
        {
            __ScribbleTrace("Warning! Devanagari parser extended beyond the end of the available characters");
        }
        else if (_foundGlyph >= 32) //Don't transform sprite, surfaces, or stuff that's non-printable
        {
            //Pull info out of the font's data structures
            var _glyphWrite = _foundGlyph;
            var _dataIndex = _fontGlyphsMap[? _glyphWrite];
            
            //If our glyph is missing, choose the missing character glyph instead!
            if (_dataIndex == undefined)
            {
                __ScribbleTrace("Couldn't find glyph data for character code " + string(_foundGlyph) + " (" + chr(_foundGlyph) + ") in font \"" + string(_fontName) + "\"");
                _glyphWrite = ord(SCRIBBLE_MISSING_CHARACTER);
                _dataIndex = _fontGlyphsMap[? _glyphWrite];
            }
            
            if (_dataIndex == undefined)
            {
                //This should only happen if SCRIBBLE_MISSING_CHARACTER is missing for a font
                __ScribbleTrace("Couldn't find glyph data for character code " + string(_glyphWrite) + " (" + chr(_glyphWrite) + ") in font \"" + string(_fontName) + "\"");
            }
            else if (_fontGlyphDataGrid[# _dataIndex, __SCRIBBLE_GLYPH_PROPR_BIDI] != __SCRIBBLE_BIDI_WHITESPACE) //Don't transform whitespace
            {
                //Add this glyph to our grid by copying from the font's own glyph data grid
                ds_grid_set_grid_region(_glyphGrid, _fontGlyphDataGrid, _dataIndex, __SCRIBBLE_GLYPH_PROPR_UNICODE, _dataIndex, __SCRIBBLE_GLYPH_PROPR_V1, _i, __SCRIBBLE_GEN_GLYPH_UNICODE);
            }
        }
        
        ++_i;
    }
    
    //Create a null terminator so we correctly handle the last character in the string
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_UNICODE      ] = 0x00;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_BIDI         ] = __SCRIBBLE_BIDI_ISOLATED;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_X            ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_Y            ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_WIDTH        ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_HEIGHT       ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_FONT_HEIGHT  ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_SEPARATION   ] = 0;
    _glyphGrid[# _glyphCount, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] = (_glyphCount > 0)? _glyphGrid[# _glyphCount-1, __SCRIBBLE_GEN_GLYPH_CONTROL_COUNT] : 0; //Make sure we collect controls at the end of a string
    
    _generatorState.__glyphCount = _glyphCount+1;
    
    #endregion
}

function __scribble_debug_krutidev(_glyphGrid)
{
    var _string = "";
    
    var _i = 0;
    while(true)
    {
        var _unicode = _glyphGrid[# _i, __SCRIBBLE_GEN_GLYPH_UNICODE];
        if (_unicode >= __SCRIBBLE_DEVANAGARI_OFFSET) _unicode -= __SCRIBBLE_DEVANAGARI_OFFSET;
        
        if (_unicode <= 0) break;
        
        _string += chr(_unicode);
        
        ++_i;
    }
    
    return _string;
}
