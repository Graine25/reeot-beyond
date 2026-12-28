//---------------------------------------------------------------------------------------
// comic.hlsl
//
// Draws a suit like the page of a comic: a few bright colors, shadows of solid ink with
// printed dots along their border, and a thin line of light around the dark side.
//
// HOW IT WORKS
//      GetSurface()  makes the picture of the suit flat: one bright tone for each color,
//                    and black for the web lines
//      GetLight()    decides for each point whether it is lit or ink. There is nothing
//                    between the two
//
// WHAT mod.toml CAN SET
//      accent   The color of the line around the dark side
//      pop      How pure the colors are. 1 is as in the picture
//      shade    How much of the body is ink, from 0 to about 1.2
//      dots     Rows of dots from the top of the screen to the bottom
//
// Beyond, a mod for EdgeOfTimeRecomp's 2.0 update.
//---------------------------------------------------------------------------------------

//---------------------------------------------------------------------------------------
// Constants
//---------------------------------------------------------------------------------------
static const float3 kUp = float3(0.0, 1.0, 0.0);
static const float kPaint = 0.9;       // The brightest a color gets, so it does not glow
static const float kSkin = 1.4;        // `pop` for skin, or it would turn red like the suit
static const float kSide = 0.6;        // How far the light comes from the side
static const float kDotShare = 0.25;   // How far the dots reach into the lit part
static const float kLineWidth = 0.22;  // Of the light around the dark side

//---------------------------------------------------------------------------------------
// Name: GetBrightness()
// Desc: How bright a color looks
//---------------------------------------------------------------------------------------
float GetBrightness(float3 c) {
  return dot(c, float3(0.299, 0.587, 0.114));
}

//---------------------------------------------------------------------------------------
// Name: Cut()
// Desc: 0 below a border and 1 above it. The step is as wide as a pixel, so it is hard
//       without being jagged
//---------------------------------------------------------------------------------------
float Cut(float border, float value) {
  return saturate((value - border) / max(fwidth(value), 0.001) + 0.5);
}

//---------------------------------------------------------------------------------------
// Name: GetDots()
// Desc: Round dots in slanted rows, as a printer sets them. 1 in the middle of a dot and
//       0 between them. They look equally large at every resolution
//---------------------------------------------------------------------------------------
float GetDots(SurfaceInput i) {
  const float2x2 slant = float2x2(0.8, 0.6, -0.6, 0.8);
  const float2 place = mul(i.pixel / i.screen.y * dots, slant);
  return saturate(1.0 - 1.4 * length(frac(place) - 0.5));
}

//---------------------------------------------------------------------------------------
// Name: GetSurface()
// Desc: Takes the small shades out of the picture. The strongest part of a color stays,
//       and the others go down with `pop`. Gray becomes white, and dark lines ink
//---------------------------------------------------------------------------------------
void GetSurface(SurfaceInput i, inout Surface s) {
  const float most = max(s.color.r, max(s.color.g, s.color.b));
  const float least = min(s.color.r, min(s.color.g, s.color.b));
  const float3 hue = s.color / max(most, 0.001);

  const float is_skin = smoothstep(0.3, 0.45, hue.g) * step(hue.b, hue.g + 0.05) * step(hue.g, hue.r);
  const float3 pure = pow(hue, lerp(pop, kSkin, is_skin));
  const float is_colored = smoothstep(0.15, 0.4, 1.0 - least / max(most, 0.001));
  const float is_paint = smoothstep(0.01, 0.05, most);

  s.color = lerp(1.0, pure, is_colored) * is_paint * kPaint;
  s.normal.xy *= 0.2;  // The shapes of the body, without the weave of the cloth
  s.gloss = 0.02;      // GetLight() reads the lamps from soft highlights
}

//---------------------------------------------------------------------------------------
// Name: GetLight()
// Desc: Rooms are bright or dark, but a drawing always has both. So this does not ask how
//       much light there is. It asks what share of it the surface reflects, and whether
//       the surface looks up. Only where there is no light at all, everything is ink
//---------------------------------------------------------------------------------------
void GetLight(SurfaceInput i, Surface s, LightInput l, inout float3 color) {
  const float lamps = GetBrightness(l.lamps);
  const float share = l.highlight / max(lamps, 0.001);
  const float3 side = normalize(cross(kUp, i.view) + 0.0001);
  const float above = saturate(dot(l.normal, normalize(kUp + i.view + side * kSide)));
  const float is_there = smoothstep(0.03, 0.08, lamps + GetBrightness(l.ambient));
  const float light = (above + 0.25 * saturate(share / 0.3)) * is_there;

  // Paint, a lighter tone where most of the light falls, and ink. The dots eat into the paint
  const float is_lit = Cut(shade + kDotShare * GetDots(i), light);
  const float is_bright = Cut(shade + 0.45, light);
  color = lerp(s.color, saturate(s.color * 1.15 + 0.12), is_bright * 0.6) * is_lit;

  // The line that lifts the dark side off a dark room
  color += accent * Cut(1.0 - kLineWidth, 1.0 - l.facing) * (1.0 - is_lit);
}
