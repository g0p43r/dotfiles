void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 base = texture(iChannel0, uv);

    vec2 p = (fragCoord * 2.0 - iResolution.xy) / iResolution.y;
    float t = iTime * 0.14;

    float stars = 0.0;
    for (int i = 0; i < 3; i++) {
        float scale = 22.0 + float(i) * 16.0;
        vec2 cell = p * scale + vec2(t * (0.15 + float(i) * 0.08), t * 0.03);
        vec2 gv = fract(cell) - 0.5;
        vec2 id = floor(cell);
        float n = fract(sin(dot(id, vec2(127.1, 311.7))) * 43758.5453123);
        float d = length(gv);
        float sparkle = 0.65 + 0.35 * sin(iTime * (1.4 + float(i)) + n * 6.2831);
        stars += smoothstep(0.06, 0.0, d) * step(0.984 - float(i) * 0.003, n) * sparkle;
    }

    float nebula = 0.0;
    nebula += 0.5 + 0.5 * sin(p.x * 2.4 + t * 1.7);
    nebula += 0.5 + 0.5 * sin(p.y * 3.1 - t * 1.1);
    nebula += 0.5 + 0.5 * sin((p.x + p.y) * 2.0 + t * 1.4);
    nebula /= 3.0;
    nebula = smoothstep(0.38, 0.92, nebula) * 0.22;

    float vignette = 1.0 - dot(uv - 0.5, uv - 0.5) * 0.9;
    vignette = clamp(vignette, 0.0, 1.0);

    vec3 starColor = vec3(0.78, 0.92, 1.0) * stars * 0.42;
    vec3 nebulaColor = mix(vec3(0.06, 0.12, 0.28), vec3(0.58, 0.14, 0.40), uv.y) * nebula;
    vec3 tint = vec3(0.01, 0.02, 0.05) * (1.0 - vignette) * 0.10;

    vec3 color = base.rgb + starColor + nebulaColor - tint;

    if (iCursorVisible.x > 0.0) {
        vec2 cursorTopLeft = iCurrentCursor.xy;
        vec2 cursorSize = max(iCurrentCursor.zw, vec2(1.0));
        vec2 cursorCenter = vec2(
            cursorTopLeft.x + cursorSize.x * 0.5,
            cursorTopLeft.y - cursorSize.y * 0.5
        );

        vec2 d = abs(fragCoord - cursorCenter) - cursorSize * 0.5;
        float dist = length(max(d, 0.0)) + min(max(d.x, d.y), 0.0);

        vec3 cursorGlowColor = mix(vec3(0.45, 0.95, 1.0), iCurrentCursorColor.rgb, 0.65);
        float pulse = 0.82 + 0.18 * sin(iTime * 7.0);
        float moveAge = max(iTime - iTimeCursorChange, 0.0);
        float shock = exp(-moveAge * 7.5);
        float ringRadius = 4.0 + moveAge * 42.0;
        float ring = smoothstep(9.0, 2.0, abs(dist - ringRadius)) * shock * 0.35;

        float innerGlow = smoothstep(24.0, 0.0, dist) * 0.16 * pulse;
        float edgeGlow = smoothstep(8.0, 0.0, abs(dist)) * 0.30;

        color += cursorGlowColor * (innerGlow + edgeGlow + ring);
    }

    fragColor = vec4(color, base.a);
}
