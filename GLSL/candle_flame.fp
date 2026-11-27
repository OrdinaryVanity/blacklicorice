
float hash21(vec2 p)
{
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

float noise21(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

void SetupMaterial(inout Material mat)
{
    vec2 uv = vTexCoord.st;

    float t = timer;

    float slowFlicker = noise21(vec2(t * 2.3, 1.7));
    float fastFlicker = noise21(vec2(t * 7.1, 4.2));

    float flicker = (slowFlicker * 0.7 + fastFlicker * 0.3);
    flicker = (flicker - 0.5) * 2.0;

    //float tip = smoothstep(0.15, 0.95, uv.y);
	float tip = 1.0;
    float sway = noise21(vec2(uv.y * 3.0, t * 3.0)) - 0.5;
    uv.x += sway * 0.10 * tip;
    uv.x += sin(t * 5.0 + uv.y * 8.0) * 0.015 * tip;

    uv.y += flicker * 0.125 * tip;
    uv.y += (noise21(vec2(uv.x * 5.0, t * 4.0)) - 0.5)
          * 0.015 * tip;
	uv = clamp(uv, 0, 1.0);
    SetMaterialProps(mat, uv);
    mat.Base = getTexel(uv);

    float brightness = 1.0
        + flicker * 0.12
        + sin(t * 11.0) * 0.025;
	mat.Base *= brightness;
	
    mat.Bright = vec4(
        brightness,
        brightness * 0.88,
        brightness * 0.65,
        mat.Base.a
    );
}