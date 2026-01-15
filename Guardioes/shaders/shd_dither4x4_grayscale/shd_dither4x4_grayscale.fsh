//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

float dither4x4(vec2 position){
	int x = int(mod(position.x, 4.0));
	int y = int(mod(position.y, 4.0));
	int index = x + y * 4;
	
	float bayer[16];
	bayer[0]  = 0.0625;
	bayer[1]  = 0.5625;
	bayer[2]  = 0.1875;
	bayer[3]  = 0.6875;
	bayer[4]  = 0.8125;
	bayer[5]  = 0.3125;
	bayer[6]  = 0.9375;
	bayer[7]  = 0.4375;
	bayer[8]  = 0.25;
	bayer[9]  = 0.75;
	bayer[10] = 0.125;
	bayer[11] = 0.625;
	bayer[12] = 1.;
	bayer[13] = 0.5;
	bayer[14] = 0.875;
	bayer[15] = 0.375;
	return bayer[index];
}

void main()
{
	vec4 base_color = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	float dither = dither4x4(gl_FragCoord.xy);
	
    //vec3 result;
    //result.r = base_color.r < dither ? 0.0 : 1.0;
    //result.g = base_color.g < dither ? 0.0 : 1.0;
    //result.b = base_color.b < dither ? 0.0 : 1.0;
	base_color.rgb = base_color.r < dither ? vec3(0.) : vec3(1.);
	
	gl_FragColor = base_color;//step(dither, base_color); //vec4(result, base_color.a);
}
