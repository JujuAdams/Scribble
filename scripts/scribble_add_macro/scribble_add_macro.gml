// Feather disable all

/// Adds a Scribble macro command tag. Macros allow you to insert string content into text at the
/// position that you use the macro. Every macro command tag is attached to a function that you
/// specify when calling `scribble_add_macro()`. When Scribble is creating a text element and
/// encounters a macro, the function will be executed and the value returned from the function will
/// be inserted into the origin text.
/// 
/// Macros are useful for all sorts of things but they are most commonly used for inserting button
/// prompts and as shorthand for longer sequences of text and command tags.
/// 
/// By default, macros are treated as "non-dynamic". That means they will be evaluated when a text
/// model is created along with all other command tags. If the return value from the function
/// changes after a text model is created then that will not be reflected in the drawn text until
/// the text elemnt is refreshed, either with the `.refresh()` method or
/// `scribble_refresh_everything()`.
/// 
/// If a macro is marked as "dynamic" then the function will be called every time a text elemnt is
/// drawn that contains the macro. If the value returned by the function differs to previously then
/// the text model will be rebuilt. Dynamic macros are slow! Try to avoid using them if you can.
/// Often a preprocessor is a better choice, as set by the `.preprocessor()` method available on
/// text element structs.
/// 
/// @param name
/// @param function
/// @param [dynamic=false]

function scribble_add_macro(_name, _function, _dynamic = false)
{
    static _system  = __ScribbleSystem();
    static _tagDict = _system.__tagDict;
    
    if (not is_string(_name))
    {
        __ScribbleError("Macro names should be strings.\n(Input to script was \"", _name, "\")");
        return;
    }
    
    _name = string_trim(_name);
    
    if (not is_callable(_function))
    {
        __ScribbleError("Invalid function provided\n(Input datatype was \"", typeof(_function), "\")");
        return;
    }
    
    __ScribbleAddTag(_name, __SCRIBBLE_TAG_MACRO, { __function: _function, __dynamic: _dynamic }, false, "(", _dynamic? "dynamic" : "static", ")");
}
