// CRT filter over the whole game (see lib/ui/crt_filter.dart).
//
// Based on Timothy Lottes' public-domain CRT shader ("FixingPixelArt",
// ported to RetroArch as crt-lottes): screen warp, gaussian scanlines and
// a shadow mask, plus a light bloom, chromatic aberration toward the edges,
// vignette and rounded tube corners.
//
// The scanlines follow the rows of the game's virtual screen, so each pixel
// row of the art gets exactly one beam, like a 240p console on a TV.
#version 460 core

#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;     // painted area, logical pixels
uniform vec2 uOrigin;   // top-left of the virtual screen, logical pixels
uniform float uPixel;   // one virtual pixel, in logical pixels
uniform float uDpr;     // device pixels per logical pixel
uniform sampler2D uTexture;

out vec4 fragColor;

// Tube curvature (Lottes' default is 1/32, 1/24; gentler here so the HUD at
// the edges stays readable). Must match crtWarp() in crt_filter.dart.
const vec2 kWarp = vec2(1.0 / 64.0, 1.0 / 40.0);
// Scanline sharpness: -8 soft, -16 hard. kScanFloor keeps the gap between
// lines from going fully black.
const float kHardScan = -10.0;
const float kScanFloor = 0.38;
// Shadow mask: darkness of the two other phosphors, light of the lit one.
const float kMaskDark = 0.72;
const float kMaskLight = 1.22;
// Compensates the light the scanlines and the mask take away.
const float kBrightBoost = 1.32;
const float kBloom = 0.22;
const float kAberration = 0.0028;
const float kCorner = 0.035;

vec2 warp(vec2 uv) {
  vec2 p = uv * 2.0 - 1.0;
  p *= vec2(1.0 + p.y * p.y * kWarp.x, 1.0 + p.x * p.x * kWarp.y);
  return p * 0.5 + 0.5;
}

vec3 fetch(vec2 uv) {
  return texture(uTexture, clamp(uv, 0.0, 1.0)).rgb;
}

// Lottes' shadow mask, in device pixels: a staggered RGB triad.
vec3 mask(vec2 pos) {
  pos.x += pos.y * 3.0;
  vec3 m = vec3(kMaskDark);
  float x = fract(pos.x / 6.0);
  if (x < 0.333) {
    m.r = kMaskLight;
  } else if (x < 0.666) {
    m.g = kMaskLight;
  } else {
    m.b = kMaskLight;
  }
  return m;
}

void main() {
  vec2 frag = FlutterFragCoord().xy;
  vec2 uv = warp(frag / uSize);

  // Off the curved tube: the black bezel.
  vec2 edge = min(uv, 1.0 - uv);
  vec2 aspect = vec2(1.0, uSize.x / uSize.y);
  vec2 corner = max(vec2(kCorner) - edge * aspect, 0.0);
  float inside = 1.0 - smoothstep(kCorner - 0.004, kCorner, length(corner));
  if (edge.x < 0.0 || edge.y < 0.0 || inside <= 0.0) {
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    return;
  }

  // Chromatic aberration: red and blue drift apart toward the edges.
  vec2 center = uv - 0.5;
  vec2 shift = center * dot(center, center) * kAberration * 4.0;
  vec3 color = vec3(fetch(uv + shift).r, fetch(uv).g, fetch(uv - shift).b);

  // Bloom: a small blur, one virtual pixel wide, added on top.
  vec2 px = vec2(uPixel) / uSize;
  vec3 glow = fetch(uv + vec2(px.x, 0.0)) + fetch(uv - vec2(px.x, 0.0)) +
      fetch(uv + vec2(0.0, px.y)) + fetch(uv - vec2(0.0, px.y));
  glow *= 0.25;
  color += glow * glow * kBloom;

  // Scanline: distance from the center of this virtual row.
  float row = (uv.y * uSize.y - uOrigin.y) / uPixel;
  float d = fract(row) - 0.5;
  float scan = mix(kScanFloor, 1.0, exp2(kHardScan * d * d));
  // Bright pixels bleed over the gap, like a real beam.
  float luma = dot(color, vec3(0.299, 0.587, 0.114));
  scan = mix(scan, 1.0, luma * 0.3);

  color *= scan * mask(frag * uDpr) * kBrightBoost;

  // Vignette.
  float vig = uv.x * uv.y * (1.0 - uv.x) * (1.0 - uv.y);
  color *= pow(clamp(vig * 16.0, 0.0, 1.0), 0.12);

  fragColor = vec4(clamp(color, 0.0, 1.0) * inside, 1.0);
}
