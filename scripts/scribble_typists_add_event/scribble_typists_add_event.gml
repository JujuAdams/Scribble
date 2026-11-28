// Feather disable all

/// Defines an event - a function that can be executed (with parameters) by an in-line command tag.
/// The function will be executed with the following parameters:
/// 
/// argument0 = Scribble text element that's executing the event
/// argument1 = Event data as found in the command tag. This is an array of strings
/// argument2 = Position of the event in the text. Position 0 is before the first character; position `n` is after the last character
/// 
/// @param name              Name of the new formatting tag to add e.g. portrait adds the tag [portrait] for use
/// @param function/method   Function or method to execute

function scribble_typists_add_event(_name, _function)
{
    if (not is_string(_name))
    {
        __ScribbleError("Event names should be strings\n(Input to script was \"", _name, "\")");
        return;
    }
    
    _name = string_trim(_name);
    
    if (not is_callable(_function))
    {
        __ScribbleError("Invalid function provided\n(Input datatype was \"", typeof(_function), "\")");
        return;
    }
    
    __ScribbleAddTag(_name, __SCRIBBLE_TAG_EVENT, { __function: _function }, false);
}
