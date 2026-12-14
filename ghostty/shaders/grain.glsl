// Static film-grain noise over the whole terminal surface.
// Raise GRAIN for stronger noise; 0.0 disables it.
const float GRAIN = 0.07;

// Cheap per-pixel hash in [0, 1).
float hash(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 color = texture(iChannel0, uv);

    // Two hashes summed give a softer, triangular distribution centered on 0.
    float n = hash(fragCoord) + hash(fragCoord + 17.17) - 1.0;

    fragColor = vec4(clamp(color.rgb + n * GRAIN, 0.0, 1.0), color.a);
}
