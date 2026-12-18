#include "ReShade.fxh"

// ============================================================================
// Adaptive Asymmetric Inverse Vignette v9 (Multi-Point Letterbox + Custom Defaults)
// ============================================================================

uniform float FrameTime < source = "frametime"; >;

// --- 1. Base Vignette (On-Foot) ---
uniform float BaseStrength <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Base Edge Lift (Stops)";
    ui_type = "slider";
    ui_min = 0.0; ui_max = 3.0; ui_step = 0.01;
> = 1.00;

uniform float BaseCenterX <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Base Center X";
    ui_type = "slider";
    ui_min = 0.20; ui_max = 0.80; ui_step = 0.005;
> = 0.500;

uniform float DayBaseCenterY <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Day Base Center Y (Top-Biased)";
    ui_type = "slider";
    ui_min = 0.20; ui_max = 0.80; ui_step = 0.005;
> = 0.510;

uniform float NightBaseCenterY <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Evening/Night Base Center Y (Bottom-Biased)";
    ui_type = "slider";
    ui_min = 0.20; ui_max = 0.80; ui_step = 0.005;
> = 0.300;

uniform float BaseRadius <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Base Inner Radius";
    ui_type = "slider";
    ui_min = 0.10; ui_max = 1.00; ui_step = 0.01;
> = 0.58;

uniform float BaseSoftness <
    ui_category = "1. Base Vignette (On-Foot)";
    ui_label = "Base Falloff Softness";
    ui_type = "slider";
    ui_min = 0.10; ui_max = 1.50; ui_step = 0.01;
> = 0.42;

// --- 2. Driving Vignette (Adaptive Extra) ---
uniform float DrivingOverallBoost <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Driving Overall Screen Boost (Stops)";
    ui_tooltip = "Full-screen shadow/midtone exposure lift applied when driving detection triggers.";
    ui_type = "slider";
    ui_min = 0.0; ui_max = 2.0; ui_step = 0.01;
> = 1.50;

uniform float DrivingExtraStrength <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Extra Driving Edge Lift (Stops)";
    ui_type = "slider";
    ui_min = 0.0; ui_max = 5.0; ui_step = 0.01;
> = 3.75;

uniform float DayDrivingCenterShiftY <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Day Driving Center Shift Y";
    ui_type = "slider";
    ui_min = -0.25; ui_max = 0.35; ui_step = 0.005;
> = 0.075;

uniform float NightDrivingCenterShiftY <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Evening/Night Driving Center Shift Y";
    ui_type = "slider";
    ui_min = -0.35; ui_max = 0.25; ui_step = 0.005;
> = -0.080;

uniform float DrivingRadius <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Driving Inner Radius";
    ui_type = "slider";
    ui_min = 0.10; ui_max = 1.00; ui_step = 0.01;
> = 0.45;

uniform float DrivingSoftness <
    ui_category = "2. Driving Vignette (Adaptive Extra)";
    ui_label = "Driving Falloff Softness";
    ui_type = "slider";
    ui_min = 0.10; ui_max = 1.50; ui_step = 0.01;
> = 0.70;

// --- 3. Asymmetric Shape ---
uniform float DayTopEdgeMult <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Day Top Edge Reach Multiplier";
    ui_type = "slider";
    ui_min = 0.40; ui_max = 3.50; ui_step = 0.01;
> = 1.80;

uniform float DayBottomEdgeMult <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Day Bottom Edge Reach Multiplier";
    ui_type = "slider";
    ui_min = 0.40; ui_max = 3.50; ui_step = 0.01;
> = 1.20;

uniform float NightTopEdgeMult <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Evening/Night Top Edge Reach Multiplier";
    ui_type = "slider";
    ui_min = 0.40; ui_max = 3.50; ui_step = 0.01;
> = 3.00;

uniform float NightBottomEdgeMult <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Evening/Night Bottom Edge Reach Multiplier";
    ui_type = "slider";
    ui_min = 0.40; ui_max = 3.50; ui_step = 0.01;
> = 2.00;

uniform float HorizontalWidthMult <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Horizontal Aspect Multiplier";
    ui_type = "slider";
    ui_min = 0.50; ui_max = 2.00; ui_step = 0.01;
> = 0.90;

uniform float CornerBoost <
    ui_category = "3. Asymmetric Shape";
    ui_label = "Diagonal Corner Boost";
    ui_type = "slider";
    ui_min = 0.00; ui_max = 1.50; ui_step = 0.01;
> = 0.03;

// --- 4. HDR Highlight Protection ---
uniform float HighlightProtectNits <
    ui_category = "4. HDR Highlight Protection";
    ui_label = "Highlight Taper Knee (Nits)";
    ui_type = "slider";
    ui_min = 50.0; ui_max = 800.0; ui_step = 5.0;
> = 146.0;

uniform float PeakCeilingNits <
    ui_category = "4. HDR Highlight Protection";
    ui_label = "Hard Peak Ceiling (Nits)";
    ui_type = "slider";
    ui_min = 600.0; ui_max = 1500.0; ui_step = 10.0;
> = 1000.0;

// --- 5. Cinematic Letterbox Exclusions ---
uniform bool LetterboxExcludeDriving <
    ui_category = "5. Cinematic Letterbox Exclusions";
    ui_label = "Letterbox: Disable Driving Detection";
    ui_tooltip = "Forces driving vignette lift off when top and bottom black bars are detected.";
> = true;

uniform bool LetterboxExcludeNight <
    ui_category = "5. Cinematic Letterbox Exclusions";
    ui_label = "Letterbox: Disable Evening/Night Detection";
    ui_tooltip = "Prevents cutscenes from shifting Day/Night state (holds current state during cutscenes).";
> = true;

uniform bool LetterboxExcludeAll <
    ui_category = "5. Cinematic Letterbox Exclusions";
    ui_label = "Letterbox: Disable All Vignette Effects";
    ui_tooltip = "Smoothly disables both Base and Driving vignette lift during letterboxed cinematics.";
> = true;

uniform float LetterboxMaxNits <
    ui_category = "5. Cinematic Letterbox Exclusions";
    ui_label = "Letterbox Bar Max Threshold (Nits)";
    ui_tooltip = "Maximum brightness (in nits) of top/bottom outer strips to be recognized as black bars.";
    ui_type = "slider";
    ui_min = 0.005; ui_max = 1.00; ui_step = 0.005;
> = 0.050;

uniform float LetterboxHoldSeconds <
    ui_category = "5. Cinematic Letterbox Exclusions";
    ui_label = "Letterbox Hold / Anti-Flicker (Sec)";
    ui_tooltip = "Holds cutscene exclusion active briefly across dark cuts to prevent bar flickering.";
    ui_type = "slider";
    ui_min = 0.0; ui_max = 3.0; ui_step = 0.05;
> = 0.60;

// --- 6. Auto-Detection & Debug ---
uniform float BottomGradThreshold <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Bottom Vignette Gradient Trigger Ratio";
    ui_tooltip = "Lower-mid vs. bottom-edge darkness ratio needed to trigger evening/night bottom bias.";
    ui_type = "slider";
    ui_min = 1.10; ui_max = 6.00; ui_step = 0.05;
> = 2.35;

uniform float BottomGradRange <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Bottom Gradient Sensitivity Range";
    ui_tooltip = "Controls how smoothly evening/night bias ramps from 0% to 100% above the gradient trigger ratio.";
    ui_type = "slider";
    ui_min = 0.10; ui_max = 4.00; ui_step = 0.05;
> = 1.10;

uniform float NightSkyThresholdNits <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Dark-Night Sky Backup Threshold (Nits)";
    ui_tooltip = "Backup upper-sky darkness threshold so night mode stays locked even when looking up at the sky.";
    ui_type = "slider";
    ui_min = 1.0; ui_max = 50.0; ui_step = 0.5;
> = 8.0;

uniform float DayNightFadeSeconds <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Evening/Night Transition Inertia (Sec)";
    ui_tooltip = "Slow fade duration so brief shadows or indoor trips do not falsely trigger evening/night shift.";
    ui_type = "slider";
    ui_min = 2.0; ui_max = 60.0; ui_step = 1.0;
> = 12.0;

uniform float DetectionThreshold <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Driving Trigger Ratio";
    ui_type = "slider";
    ui_min = 1.20; ui_max = 8.00; ui_step = 0.05;
> = 2.00;

uniform float DetectionRange <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Driving Sensitivity Range";
    ui_type = "slider";
    ui_min = 0.20; ui_max = 5.00; ui_step = 0.05;
> = 1.00;

uniform float SmoothSpeed <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Driving Fade Speed";
    ui_type = "slider";
    ui_min = 0.1; ui_max = 15.0; ui_step = 0.1;
> = 0.1;

uniform float ManualTestOverride <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Driving Override (-1 = Auto, 0..1 = Force)";
    ui_type = "slider";
    ui_min = -1.0; ui_max = 1.0; ui_step = 0.05;
> = -1.00;

uniform bool ShowDebugOverlay <
    ui_category = "6. Auto-Detection & Debug";
    ui_label = "Show Mask & Detection Bars";
> = false;

// RGBA16F ping-pong textures:
// R = Driving Detect (0..1), G = Evening/Night Factor (0..1),
// B = Letterbox Smooth Active (0..1), A = Letterbox Hold Timer (Seconds remaining)
texture2D TexVignetteStateA { Width = 1; Height = 1; Format = RGBA16F; };
sampler2D SamplerVignetteStateA { Texture = TexVignetteStateA; };

texture2D TexVignetteStateB { Width = 1; Height = 1; Format = RGBA16F; };
sampler2D SamplerVignetteStateB { Texture = TexVignetteStateB; };

// --- HDR Color Space Conversion Helpers (1.0 Linear = 80 Nits) ---
float3 PQToLinear(float3 pq)
{
    const float m1 = 0.1593017578125;
    const float m2 = 78.84375;
    const float c1 = 0.8359375;
    const float c2 = 18.8515625;
    const float c3 = 18.6875;

    float3 p = pow(max(pq, 0.0), 1.0 / m2);
    float3 num = max(p - c1, 0.0);
    float3 den = max(c2 - c3 * p, 1e-6);
    return pow(num / den, 1.0 / m1) * 125.0;
}

float3 LinearToPQ(float3 lin)
{
    const float m1 = 0.1593017578125;
    const float m2 = 78.84375;
    const float c1 = 0.8359375;
    const float c2 = 18.8515625;
    const float c3 = 18.6875;

    float3 y = max(lin / 125.0, 0.0);
    float3 ym = pow(y, m1);
    return pow((c1 + c2 * ym) / (1.0 + c3 * ym), m2);
}

float3 ToLinear(float3 c)
{
#if BUFFER_COLOR_SPACE == 3
    return PQToLinear(c);
#elif BUFFER_COLOR_SPACE == 2
    return max(c, 0.0);
#else
    return pow(max(c, 0.0), 2.2);
#endif
}

float3 FromLinear(float3 c)
{
#if BUFFER_COLOR_SPACE == 3
    return LinearToPQ(c);
#elif BUFFER_COLOR_SPACE == 2
    return max(c, 0.0);
#else
    return pow(max(c, 0.0), 1.0 / 2.2);
#endif
}

float GetLuma(float3 lin)
{
#if BUFFER_COLOR_SPACE == 3
    return dot(lin, float3(0.2627, 0.6780, 0.0593));
#else
    return dot(lin, float3(0.2126, 0.7152, 0.0722));
#endif
}

float SampleNits(float2 uv)
{
    return GetLuma(ToLinear(tex2Dlod(ReShade::BackBuffer, float4(uv, 0, 0)).rgb)) * 80.0;
}

float Median5(float v0, float v1, float v2, float v3, float v4)
{
    float a = min(v0, v1); float b = max(v0, v1);
    float c = min(v2, v3); float d = max(v2, v3);
    float lo1 = max(a, c); float hi1 = min(b, d);
    float m1 = min(lo1, hi1); float m2 = max(lo1, hi1);
    return clamp(v4, m1, m2);
}

float4 PS_DetectVignette(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    float4 prevState = tex2Dlod(SamplerVignetteStateB, float4(0.5, 0.5, 0, 0));
    float dt = FrameTime * 0.001;

    // Sample inner mid-ring first so both Letterbox and Driving detection can use it
    float mid1Nits = SampleNits(float2(0.35, 0.42));
    float mid2Nits = SampleNits(float2(0.65, 0.42));
    float mid3Nits = SampleNits(float2(0.35, 0.62));
    float mid4Nits = SampleNits(float2(0.65, 0.62));
    float midAvgNits = (mid1Nits + mid2Nits + mid3Nits + mid4Nits) * 0.25;
    float midAvg = midAvgNits / 80.0;

    // 0. Multi-Point Cinematic Letterbox Detection
    float topMed = Median5(
        SampleNits(float2(0.18, 0.008)),
        SampleNits(float2(0.34, 0.008)),
        SampleNits(float2(0.50, 0.008)),
        SampleNits(float2(0.66, 0.008)),
        SampleNits(float2(0.82, 0.008))
    );
    float botMed = Median5(
        SampleNits(float2(0.18, 0.992)),
        SampleNits(float2(0.34, 0.992)),
        SampleNits(float2(0.50, 0.992)),
        SampleNits(float2(0.66, 0.992)),
        SampleNits(float2(0.82, 0.992))
    );

    float centerNits = SampleNits(float2(0.50, 0.50));
    float lowLeftNits = SampleNits(float2(0.25, 0.72));
    float lowRightNits = SampleNits(float2(0.75, 0.72));
    float activeSceneNits = max(max(midAvgNits, centerNits), max(lowLeftNits, lowRightNits));

    float barsDark = step(max(topMed, botMed), LetterboxMaxNits);
    float centerLit = smoothstep(0.25, 1.25, activeSceneNits);
    float instantLetterbox = barsDark * centerLit;

    float holdTimer = prevState.a;
    if (instantLetterbox > 0.5)
        holdTimer = LetterboxHoldSeconds;
    else
        holdTimer = max(0.0, holdTimer - dt);

    float targetLetterbox = (instantLetterbox > 0.5 || holdTimer > 0.0) ? 1.0 : 0.0;
    float lbAlpha = saturate(dt * 6.0);
    float nextLetterbox = lerp(prevState.b, targetLetterbox, lbAlpha);
    bool isLetterbox = (targetLetterbox > 0.5);

    // 1. Driving vignette detection
    float cTL = SampleNits(float2(0.04, 0.05)) / 80.0;
    float cTR = SampleNits(float2(0.96, 0.05)) / 80.0;
    float cBL = SampleNits(float2(0.04, 0.95)) / 80.0;
    float cBR = SampleNits(float2(0.96, 0.95)) / 80.0;

    float cornerMax = max(max(cTL, cTR), max(cBL, cBR));
    float cornerAvg = (cTL + cTR + cBL + cBR) * 0.25;
    float cornerRef = lerp(cornerAvg, cornerMax, 0.35);

    float sceneGate = smoothstep(0.015, 0.08, midAvg);
    float ratio = (midAvg + 0.005) / (cornerRef + 0.005);
    float rawDrive = saturate((ratio - DetectionThreshold) / max(DetectionRange, 0.01)) * sceneGate;

    if (isLetterbox && (LetterboxExcludeDriving || LetterboxExcludeAll))
        rawDrive = 0.0;

    if (ManualTestOverride >= 0.0)
        rawDrive = saturate(ManualTestOverride);

    float driveSpeed = (isLetterbox && (LetterboxExcludeDriving || LetterboxExcludeAll)) ? max(SmoothSpeed, 5.0) : SmoothSpeed;
    float driveAlpha = (ManualTestOverride >= 0.0) ? 1.0 : saturate(dt * driveSpeed);
    float nextDrive = lerp(prevState.r, rawDrive, driveAlpha);

    // 2. Evening/Night Bottom-Gradient Detection + Dark-Sky Backup
    float nextNight = prevState.g;
    if (!(isLetterbox && (LetterboxExcludeNight || LetterboxExcludeAll)))
    {
        float lowMidMed = Median5(
            SampleNits(float2(0.20, 0.72)),
            SampleNits(float2(0.35, 0.72)),
            SampleNits(float2(0.50, 0.72)),
            SampleNits(float2(0.65, 0.72)),
            SampleNits(float2(0.80, 0.72))
        );
        float botEdgeMed = Median5(
            SampleNits(float2(0.20, 0.985)),
            SampleNits(float2(0.35, 0.985)),
            SampleNits(float2(0.50, 0.985)),
            SampleNits(float2(0.65, 0.985)),
            SampleNits(float2(0.80, 0.985))
        );

        float upMidMed = Median5(
            SampleNits(float2(0.20, 0.28)),
            SampleNits(float2(0.35, 0.28)),
            SampleNits(float2(0.50, 0.28)),
            SampleNits(float2(0.65, 0.28)),
            SampleNits(float2(0.80, 0.28))
        );
        float topEdgeMed = Median5(
            SampleNits(float2(0.20, 0.015)),
            SampleNits(float2(0.35, 0.015)),
            SampleNits(float2(0.50, 0.015)),
            SampleNits(float2(0.65, 0.015)),
            SampleNits(float2(0.80, 0.015))
        );

        float botDropRatio = (lowMidMed + 0.25) / (botEdgeMed + 0.25);
        float topDropRatio = (upMidMed + 0.25) / (topEdgeMed + 0.25);
        float botOverTopBias = smoothstep(0.95, 1.35, botDropRatio / max(topDropRatio, 0.1));
        float botGate = smoothstep(0.4, 2.0, lowMidMed);

        float botGradScore = saturate((botDropRatio - BottomGradThreshold) / max(BottomGradRange, 0.05)) * botOverTopBias * botGate;

        float upperSkyMed = Median5(
            SampleNits(float2(0.20, 0.14)),
            SampleNits(float2(0.35, 0.18)),
            SampleNits(float2(0.50, 0.12)),
            SampleNits(float2(0.65, 0.18)),
            SampleNits(float2(0.80, 0.14))
        );
        float skyNightScore = 1.0 - smoothstep(NightSkyThresholdNits * 0.45, NightSkyThresholdNits * 1.45, upperSkyMed);

        float rawNight = max(botGradScore, skyNightScore);
        float nightAlpha = saturate(dt / max(DayNightFadeSeconds, 0.5));
        nextNight = lerp(prevState.g, rawNight, nightAlpha);
    }

    return float4(nextDrive, nextNight, nextLetterbox, holdTimer);
}

float4 PS_CopyState(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    return tex2Dlod(SamplerVignetteStateA, float4(0.5, 0.5, 0, 0));
}

float4 PS_ApplyInverseVignette(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    float4 color = tex2D(ReShade::BackBuffer, uv);
    float4 state = tex2Dlod(SamplerVignetteStateA, float4(0.5, 0.5, 0, 0));
    float detect = state.r;
    float nightFactor = state.g;
    float letterbox = state.b;

    float allEffectMult = LetterboxExcludeAll ? (1.0 - letterbox) : 1.0;

    float currentBaseY = lerp(DayBaseCenterY, NightBaseCenterY, nightFactor);
    float currentDriveShiftY = lerp(DayDrivingCenterShiftY, NightDrivingCenterShiftY, nightFactor);
    float2 activeCenter = float2(BaseCenterX, currentBaseY + currentDriveShiftY * detect);

    float activeRadius = lerp(BaseRadius, DrivingRadius, detect);
    float activeSoftness = lerp(BaseSoftness, DrivingSoftness, detect);

    float currentTopMult = lerp(DayTopEdgeMult, NightTopEdgeMult, nightFactor);
    float currentBotMult = lerp(DayBottomEdgeMult, NightBottomEdgeMult, nightFactor);

    float2 delta = uv - activeCenter;
    delta.x *= HorizontalWidthMult;
    delta.y *= (delta.y < 0.0) ? currentTopMult : currentBotMult;

    float diagFactor = abs(delta.x * delta.y) * 4.0 * CornerBoost;
    float dist = length(delta) + diagFactor;

    float mask = smoothstep(activeRadius, activeRadius + max(activeSoftness, 0.001), dist);

    // Combine full-screen driving boost + radial edge lift
    float radialStops = BaseStrength + DrivingExtraStrength * detect;
    float fullScreenStops = DrivingOverallBoost * detect;
    float totalStops = (radialStops * mask + fullScreenStops) * allEffectMult;

    float3 lin = ToLinear(color.rgb);
    float lumaNits = GetLuma(lin) * 80.0;

    float kneeNits = max(HighlightProtectNits, 10.0);
    float highlightTaper = exp(-lumaNits / kneeNits);
    float effectiveStops = totalStops * highlightTaper;

    float gain = exp2(effectiveStops);
    float3 lifted = lin * gain;

    float ceilingLin = PeakCeilingNits / 80.0;
    float maxOrig = max(max(lin.r, lin.g), lin.b);
    float maxLifted = max(max(lifted.r, lifted.g), lifted.b);
    float allowedPeak = max(ceilingLin, maxOrig);

    if (maxLifted > allowedPeak && maxLifted > 0.0)
    {
        lifted *= (allowedPeak / maxLifted);
    }

    float3 outRGB = FromLinear(lifted);

    if (ShowDebugOverlay)
    {
        outRGB = lerp(outRGB, float3(0.0, 0.8, 0.2), mask * 0.25);

        // Top green bar = Driving Detect (0..100%)
        if (uv.x > 0.02 && uv.x < 0.22 && uv.y > 0.03 && uv.y < 0.045)
        {
            float barFill = saturate((uv.x - 0.02) / 0.20);
            outRGB = (barFill <= detect) ? float3(0.1, 0.9, 0.3) : float3(0.15, 0.15, 0.15);
        }

        // Second blue bar = Evening/Night Bottom-Bias Factor (0..100%)
        if (uv.x > 0.02 && uv.x < 0.22 && uv.y > 0.050 && uv.y < 0.065)
        {
            float barFill = saturate((uv.x - 0.02) / 0.20);
            outRGB = (barFill <= nightFactor) ? float3(0.2, 0.55, 1.0) : float3(0.15, 0.15, 0.15);
        }

        // Third amber bar = Letterbox Cutscene Active (0..100%)
        if (uv.x > 0.02 && uv.x < 0.22 && uv.y > 0.070 && uv.y < 0.085)
        {
            float barFill = saturate((uv.x - 0.02) / 0.20);
            outRGB = (barFill <= letterbox) ? float3(1.0, 0.70, 0.1) : float3(0.15, 0.15, 0.15);
        }
    }

    return float4(outRGB, color.a);
}

technique AdaptiveInverseVignette
{
    pass Detect
    {
        VertexShader = PostProcessVS;
        PixelShader = PS_DetectVignette;
        RenderTarget = TexVignetteStateA;
    }
    pass SaveState
    {
        VertexShader = PostProcessVS;
        PixelShader = PS_CopyState;
        RenderTarget = TexVignetteStateB;
    }
    pass Apply
    {
        VertexShader = PostProcessVS;
        PixelShader = PS_ApplyInverseVignette;
    }
}
