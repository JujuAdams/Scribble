typist = scribble_typist();
typist.in(0.1, 0);

scribble_add_typist_event("sdm", function(_element, _parameters)
{
    show_debug_message(_parameters);
});