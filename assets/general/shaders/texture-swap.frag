#pragma header

uniform sampler2D swapTexture;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec4 color = flixel_texture2D(bitmap, uv);
    vec4 texColor = flixel_texture2D(swapTexture, uv);

    if (color.a > 0.0)
    {
        color.rgb = texColor.rgb;
    }

    gl_FragColor = color;
}