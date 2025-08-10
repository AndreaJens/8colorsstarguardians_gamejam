shader_type canvas_item;
uniform sampler2D transitionSprite;
uniform vec4 color : hint_color;
uniform float t;

void fragment() {
  float threshold = texture(transitionSprite, UV).r;
  if(threshold < t)
	discard;
  COLOR = color;
}
