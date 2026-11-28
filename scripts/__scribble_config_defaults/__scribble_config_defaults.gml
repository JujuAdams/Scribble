//Default vertex colour when drawing text models. This can be overwritten by the
//`.starting_format()` text element method. This will not affect `draw_text_scribble()`
//which instead uses `draw_get_color()`.
#macro SCRIBBLE_DEFAULT_COLOR  c_white

//Default horizontal alignment for text. This can be changed using the `.align()` text element
//method. This will not affect `draw_text_scribble()` which instead uses `draw_get_halign()`.
#macro SCRIBBLE_DEFAULT_HALIGN  fa_left

//Default vertical alignment for text. This can be changed using the `.align()` text element
//method. This will not affect `draw_text_scribble()` which instead uses `draw_get_valign()`.
#macro SCRIBBLE_DEFAULT_VALIGN  fa_top

//The default animation speed for sprites inserted into text.
#macro SCRIBBLE_DEFAULT_SPRITE_SPEED  1

//Global scaling factor applied to all sprites. This is applied multiplicatively with the [scale]
//tag etc.
#macro SCRIBBLE_GLOBAL_SPRITE_SCALE  1

//Default bilinear filtering state to force for inline graphics. Set to `undefined` to use the
//global bilinear filtering state at the time the text element is drawn.
#macro SCRIBBLE_DEFAULT_GRAPHICS_FILTERING  undefined

//Default duration of the [delay] command, in milliseconds.
#macro SCRIBBLE_DEFAULT_DELAY_DURATION  450

//The x-axis displacement when using the [slant] tag as a proportion of the glyph height.
#macro SCRIBBLE_SLANT_GRADIENT  0.25

//Default z-position when drawing text models. This can be overwritten by the `.z()` text element
//method.
#macro SCRIBBLE_DEFAULT_Z  0

//Default reveal type to use for the `scribble_unique()` typewriter. This value must be one of the
//`SCRIBBLE_REVEAL_PER_*` macros.
#macro SCRIBBLE_DEFAULT_REVEAL_MODE  SCRIBBLE_REVEAL_PER_CHAR

//Whether Scribble should default to using visual bounding boxes or logical bounding boxes. Visual
//bounding boxes are built from the vertex buffer quad coordinates. Logical bounding boxes are
//built from the layout information used to calculate glyph positions.
#macro SCRIBBLE_DEFAULT_VISUAL_BBOXES  false

#macro SCRIBBLE_DEFAULT_SCROLL_SPEED  4  //pixels per frame
#macro SCRIBBLE_DEFAULT_AUTOSCROLL_PAUSE_TIME  45  //frames

#macro SCRIBBLE_DEFAULT_PAN_SPEED  4  //pixels per frame
#macro SCRIBBLE_DEFAULT_AUTOPAN_PAUSE_TIME  45  //frames



//Default shadow properties. Shadow colour and shadow alpha apply to both baked shadows as well as
//SDF shadows (i.e. `.shadow()` and `.sdf_shadow()`).
#macro SCRIBBLE_DEFAULT_SHADOW_COLOR  #000000
#macro SCRIBBLE_DEFAULT_SHADOW_ALPHA  0

//Further default shadow properties. Shadow offset and softness only apply to SDF shadows.
#macro SCRIBBLE_DEFAULT_SHADOW_X_OFFSET   0
#macro SCRIBBLE_DEFAULT_SHADOW_Y_OFFSEST  0
#macro SCRIBBLE_DEFAULT_SHADOW_SOFTNESS   0.25



//Default outline colour and alpha. This applies to both baked outlines as well as SDF outlines
//(i.e. `.outline()` and `.sdf_outline()`).
#macro SCRIBBLE_DEFAULT_OUTLINE_COLOR  #000000
#macro SCRIBBLE_DEFAULT_OUTLINE_ALPHA  0

//Default SDF outline thickness. This only applies to SDF outlines.
#macro SCRIBBLE_DEFAULT_OUTLINE_THICKNESS  0



//Default rainbow and cycle frequency. Larger values create more colour changes over a certain
//number of characters. This value should be between 0 and 1.
#macro SCRIBBLE_DEFAULT_CYCLE_FREQUENCY  0.02

//Default rainbow and cycle speed. Larger numbers cause characters to change colour faster.
#macro SCRIBBLE_DEFAULT_CYCLE_SPEED  0.01



//Default wave amplitude, in pixels.
#macro SCRIBBLE_DEFAULT_WAVE_SIZE  4

//Default wave frequency. Larger values create more "humps" over a certain number of characters.
#macro SCRIBBLE_DEFAULT_WAVE_FREQUENCY  50

//Default wave speed. Larger numbers cause characters to move up and down more rapidly.
#macro SCRIBBLE_DEFAULT_WAVE_SPEED  0.2



//Default shake amplitude, in pixels.
#macro SCRIBBLE_DEFAULT_SHAKE_SIZE  2

//Default shake speed. Larger values cause characters to move around more rapidly.
#macro SCRIBBLE_DEFAULT_SHAKE_SPEED  0.4



//Default maximum wobble angle. Larger values cause glyphs to oscillate further to the left and
//right.
#macro SCRIBBLE_DEFAULT_WOBBLE_ANGLE  20

//Default wobble frequency. Larger values cause glyphs to oscillate faster.
#macro SCRIBBLE_DEFAULT_WOBBLE_FREQ  0.15



//Default pulse scale offset. A value of 0 will cause no visible scaling changes for a glyph, a
//value of 1 will cause a glyph to double in size.
#macro SCRIBBLE_DEFAULT_PULSE_SCALE  0.4

//Default pulse speed. Larger values cause glyph scales to pulse faster.
#macro SCRIBBLE_DEFAULT_PULSE_SPEED  0.1



//Default wheel amplitude, in pixels.
#macro SCRIBBLE_DEFAULT_WHEEL_SIZE  1

//Default wheel frequency. Larger values create more "humps" over a certain number of characters.
#macro SCRIBBLE_DEFAULT_WHEEL_FREQUENCY  0.5

//Default wheel speed. Larger numbers cause characters to move up and down more rapidly.
#macro SCRIBBLE_DEFAULT_WHEEL_SPEED  0.2



//Default jitter minimum scale. Unlike `SCRIBBLE_DEFAULT_PULSE_SCALE` this is not an offset.
#macro SCRIBBLE_DEFAULT_JITTER_MIN_SCALE  0.7

//Default jitter maximum scale. Unlike `SCRIBBLE_DEFAULT_PULSE_SCALE` this is not an offset.
#macro SCRIBBLE_DEFAULT_JITTER_MAX_SCALE  1.2

//Default jitter speed. Larger values cause glyph scales to fluctuate faster.
#macro SCRIBBLE_DEFAULT_JITTER_SPEED  0.4
