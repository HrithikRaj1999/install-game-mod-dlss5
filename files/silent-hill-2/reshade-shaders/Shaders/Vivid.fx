// Vivid.fx - brightness and colour filter for Silent Hill 2 (SDR).
// Press F7 in game to switch it on or off. Sliders are in the ReShade panel (Home).

uniform float Exposure < ui_type = "slider"; ui_min = -1.0; ui_max = 1.5; ui_step = 0.01;
    ui_label = "Brightness"; ui_tooltip = "Lifts the whole picture. Bright areas are protected from turning white."; > = 0.100;
uniform float Midtones < ui_type = "slider"; ui_min = 0.7; ui_max = 1.6; ui_step = 0.01;
    ui_label = "Shadow / midtone lift"; ui_tooltip = "Higher opens up dark areas. Lower keeps them moody."; > = 1.140;
uniform float Contrast < ui_type = "slider"; ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
    ui_label = "Contrast"; > = 0.500;
uniform float Vibrance < ui_type = "slider"; ui_min = 0.0; ui_max = 2.0; ui_step = 0.01;
    ui_label = "Vibrance (dull colours)"; ui_tooltip = "Boosts weak colours most and leaves strong ones, such as skin, mostly alone."; > = 0.650;
uniform float Saturation < ui_type = "slider"; ui_min = -1.0; ui_max = 1.0; ui_step = 0.01;
    ui_label = "Saturation (all colours)"; > = 0.100;
uniform float Warmth < ui_type = "slider"; ui_min = -0.10; ui_max = 0.10; ui_step = 0.005;
    ui_label = "Warmth"; ui_tooltip = "Positive is warmer, negative is cooler."; > = -0.008;

uniform float GrainCleanup < ui_type = "slider"; ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
    ui_label = "Grain clean-up"; ui_tooltip = "Removes speckle from smooth areas such as fog, sky and walls. Leaves, grass and edges are left alone. 0 is off."; > = 1.000;

uniform float DetailSharpness < ui_type = "slider"; ui_min = 0.0; ui_max = 1.5; ui_step = 0.01;
    ui_label = "Detail sharpness"; ui_tooltip = "Sharpens only real detail. Fog, sky, skin and smooth walls are never sharpened. 0 is off."; > = 0.50;

texture BackBufferTex : COLOR;
sampler BackBuffer { Texture = BackBufferTex; };

static const float3 LUMA = float3(0.2126, 0.7152, 0.0722);

void VS_Full(uint id : SV_VertexID, out float4 pos : SV_Position, out float2 uv : TEXCOORD)
{
    uv.x = (id == 2) ? 2.0 : 0.0;
    uv.y = (id == 1) ? 2.0 : 0.0;
    pos = float4(uv * float2(2.0, -2.0) + float2(-1.0, 1.0), 0.0, 1.0);
}

// Removes grain from smooth areas (fog, sky, walls, skin) and sharpens only where there
// is real detail (leaves, bark, stitching, signs). Limits follow the local brightness,
// because the grain is weaker in the dark. Hard outlines are not sharpened (no halos).
float3 CleanAndSharpen(int2 p, float3 c)
{
    const int2 LAST = int2(BUFFER_WIDTH - 1, BUFFER_HEIGHT - 1);
    float lc = dot(c, LUMA);

    float mean = 0.0, sq = 0.0, near = 0.0, lo = 10.0, hi = -10.0;
    for (int y = -2; y <= 2; y++)
    {
        for (int x = -2; x <= 2; x++)
        {
            float l = dot(tex2Dfetch(BackBuffer, clamp(p + int2(x, y), int2(0, 0), LAST)).rgb, LUMA);
            mean += l; sq += l * l;
            if (abs(x) <= 1 && abs(y) <= 1)
            {
                near += l;
                if (x != 0 || y != 0) { lo = min(lo, l); hi = max(hi, l); }
            }
        }
    }
    mean /= 25.0; near /= 9.0;
    float spread = sqrt(max(sq / 25.0 - mean * mean, 0.0));
    float level = mean + 0.03;
    float rel = spread / level;

    float sigma = 0.065 * level;
    float3 sum = 0.0; float wsum = 0.0;
    for (int j = -2; j <= 2; j++)
    {
        for (int i = -2; i <= 2; i++)
        {
            float3 t = tex2Dfetch(BackBuffer, clamp(p + int2(i, j), int2(0, 0), LAST)).rgb;
            float d = dot(t, LUMA) - lc;
            float w = exp(-d * d / (2.0 * sigma * sigma));
            sum += t * w; wsum += w;
        }
    }

    float smoothArea = max(1.0 - smoothstep(0.035, 0.08, rel), 0.5 * (1.0 - smoothstep(0.08, 0.26, rel)));
    float3 o = lerp(c, sum / wsum, GrainCleanup * smoothArea);

    float lo0 = dot(o, LUMA);
    float l1 = lerp(lo0, clamp(lo0, lo, hi), GrainCleanup);          // single stray pixels
    float q = DetailSharpness * smoothstep(0.10, 0.24, rel) * (1.0 - smoothstep(0.16, 0.30, spread));
    float l2 = clamp(l1 + (l1 - near) * q, min(lo, l1), max(hi, l1)); // never past its neighbours
    return saturate(o + (l2 - lo0));
}

float3 PS_Vivid(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    float3 c = saturate(tex2Dfetch(BackBuffer, int2(pos.xy)).rgb);
    c = CleanAndSharpen(int2(pos.xy), c);

    // Brightness in linear light, with a soft roll-off so the sky keeps its detail.
    c *= exp2(Exposure / 2.2);
    const float k = 0.8;
    float3 rolled = k + (1.0 - k) * (1.0 - exp(-(c - k) / (1.0 - k)));
    c = (c > k) ? rolled : c;

    // Midtone lift and contrast on brightness only, so hues do not shift.
    float y = max(dot(c, LUMA), 1e-5);
    float y2 = pow(saturate(y), 1.0 / Midtones);
    y2 = lerp(y2, y2 * y2 * (3.0 - 2.0 * y2), Contrast);
    c *= y2 / y;

    // Vibrance: strongest on dull colours, none on pure grey noise.
    y = dot(c, LUMA);
    float mx = max(c.r, max(c.g, c.b));
    float mn = min(c.r, min(c.g, c.b));
    float s = saturate((mx - mn) / max(mx, 1e-4));
    float boost = Saturation + Vibrance * (1.0 - s) * (1.0 - s) * saturate(s * 12.0);
    // Bright, nearly white sky and fog keep their natural colour.
    float white = smoothstep(0.50, 0.85, y) * (1.0 - smoothstep(0.15, 0.40, s));
    float amount = 1.0 + boost * (1.0 - white);
    c = y + (c - y) * amount;

    c *= 1.0 + Warmth * saturate(y * 1.2) * float3(1.0, 0.25, -0.8);

    // Tiny noise so the lifted fog and sky do not show colour steps.
    float n = frac(52.9829189 * frac(dot(pos.xy, float2(0.06711056, 0.00583715))));
    return saturate(c + (n - 0.5) / 255.0);
}

technique Vivid < ui_label = "Realistic horror look (F7)"; toggle = 0x76; >
{
    pass { VertexShader = VS_Full; PixelShader = PS_Vivid; }
}
