shader_type canvas_item;

uniform float force : hint_range(0.0, 0.2) = 0.02;
uniform float frequence : hint_range(1.0, 50.0) = 15.0;
uniform float vitesse : hint_range(0.0, 20.0) = 5.0;
uniform float alpha : hint_range(0.0, 1.0);
uniform vec3 color : source_color;
uniform vec2 uv_change = vec2(1.);
uniform vec2 offset;
void fragment() {
	vec2 uv = UV * uv_change + offset;
	uv.x += sin(uv.y * frequence + TIME * vitesse) * force;
	uv.y += cos(uv.x * frequence + TIME * vitesse) * force;
	vec4 tex = texture(TEXTURE, uv);
	vec3 final_rgb = mix(tex.rgb, color, 0.5);

	COLOR = vec4(final_rgb, tex.a * alpha);
}
