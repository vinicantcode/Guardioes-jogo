//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

float dither16x16(vec2 position) {
    vec2 p = mod(position, 16.0);

    float x = p.x;
    float y = p.y;

    float v = 0.0;

    v += mod(x, 2.0) * 128.0;
    v += mod(y, 2.0) * 64.0;

    v += mod(floor(x / 2.0), 2.0) * 32.0;
    v += mod(floor(y / 2.0), 2.0) * 16.0;

    v += mod(floor(x / 4.0), 2.0) * 8.0;
    v += mod(floor(y / 4.0), 2.0) * 4.0;

    v += mod(floor(x / 8.0), 2.0) * 2.0;
    v += mod(floor(y / 8.0), 2.0) * 1.0;

    return (v + 1.0) / 256.0;
}

void main()
{
	vec4 base_color = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	float dither = dither16x16(gl_FragCoord.xy);
	float gray = (base_color.r + base_color.g + base_color.b)/3.;
	base_color.rgb = gray < dither ? vec3(0.0) : vec3(1.0);

    //vec3 result;
    //result.r = base_color.r < dither ? 0.0 : 1.0;
    //result.g = base_color.g < dither ? 0.0 : 1.0;
    //result.b = base_color.b < dither ? 0.0 : 1.0;
	//base_color.rgb = base_color.r < dither ? vec3(0.) : vec3(1.);
	
	gl_FragColor = base_color;//step(dither, base_color); //vec4(result, base_color.a);
}
