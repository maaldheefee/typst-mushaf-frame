// themes.typ — Built-in color themes and dynamic SVG palette remapping.

#let _svg-raw = read("/assets/ayahbox.svg")

/// Built-in ornamental color schemes.
///
/// Each theme defines:
/// - `primary`: dark band / foliage accent
/// - `primary-light`: bright band / foliage highlight
/// - `tint`: soft inner wash
/// - `accent`: deep floral / medallion tone
/// - `accent-light`: light floral / medallion highlight
/// - `outline`: structural linework stroke/fill
/// - `highlight`: bright inner cutouts (typically page background / white)
#let themes = (
  // Original Madinah rose & green motif
  classic: (
    primary: rgb("#568633"),
    primary-light: rgb("#66a732"),
    tint: rgb("#c1d1b9"),
    accent: rgb("#d65f9b"),
    accent-light: rgb("#e5a3c2"),
    outline: rgb("#40453e"),
    highlight: white,
  ),
  // Warm Ottoman / Madinah antique gold & bronze
  gold: (
    primary: rgb("#7a5c28"),
    primary-light: rgb("#a68038"),
    tint: rgb("#e6d8b8"),
    accent: rgb("#b8862b"),
    accent-light: rgb("#e8cf94"),
    outline: rgb("#3e321e"),
    highlight: white,
  ),
  // Deep Islamic emerald & warm gold medallions
  emerald: (
    primary: rgb("#165b41"),
    primary-light: rgb("#237a57"),
    tint: rgb("#c4dcd2"),
    accent: rgb("#b88930"),
    accent-light: rgb("#e6ce96"),
    outline: rgb("#1d332a"),
    highlight: white,
  ),
  // Lapis lazuli royal blue & gold
  royal: (
    primary: rgb("#1d4078"),
    primary-light: rgb("#2e5ca3"),
    tint: rgb("#c8d6ea"),
    accent: rgb("#c28e2c"),
    accent-light: rgb("#ebd49d"),
    outline: rgb("#1c283d"),
    highlight: white,
  ),
  // Warm parchment / manuscript sepia
  sepia: (
    primary: rgb("#6b4c35"),
    primary-light: rgb("#8c674a"),
    tint: rgb("#dfd3c3"),
    accent: rgb("#9e6b43"),
    accent-light: rgb("#d8bba0"),
    outline: rgb("#3b2d22"),
    highlight: rgb("#fcf9f2"),
  ),
  // High-contrast monochrome for B&W printing
  monochrome: (
    primary: luma(65),
    primary-light: luma(105),
    tint: luma(215),
    accent: luma(85),
    accent-light: luma(175),
    outline: luma(35),
    highlight: white,
  ),
  // Light, toner-friendly B&W theme for crisp laser printing and photocopying
  print: (
    primary: luma(170),
    primary-light: luma(200),
    tint: luma(244),
    accent: luma(150),
    accent-light: luma(225),
    outline: luma(75),
    highlight: white,
  ),
)

/// Resolve a theme name (`"classic"`, `"gold"`, `"emerald"`, `"royal"`,
/// `"sepia"`, `"monochrome"`) or partial custom dictionary into a full palette.
#let resolve-theme(theme) = {
  let base = themes.classic
  if type(theme) == str {
    assert(
      theme in themes,
      message: "unknown mushaf-frame theme '" + theme + "'; expected one of: " + themes.keys().join(", "),
    )
    themes.at(theme)
  } else if type(theme) == dictionary {
    let primary = theme.at("primary", default: base.primary)
    let accent = theme.at("accent", default: primary)
    (
      primary: primary,
      primary-light: theme.at("primary-light", default: primary.lighten(18%)),
      tint: theme.at("tint", default: primary.lighten(72%)),
      accent: accent,
      accent-light: theme.at("accent-light", default: accent.lighten(45%)),
      outline: theme.at("outline", default: primary.darken(45%)),
      highlight: theme.at("highlight", default: white),
    )
  } else {
    panic("theme must be a preset name (str) or a color dictionary")
  }
}

/// Produce themed SVG bytes by remapping the semantic palette slots in
/// `assets/ayahbox.svg`.
#let themed-svg-bytes(theme) = {
  if theme == "classic" {
    return bytes(_svg-raw)
  }
  let p = resolve-theme(theme)
  let hex(c) = c.to-hex()
  let mix(t) = color.mix((p.accent, 100% - t), (p.accent-light, t)).to-hex()

  let svg = _svg-raw
    // Outline / linework
    .replace("#40453e", hex(p.outline))
    // Primary foliage / band
    .replace("#568633", hex(p.primary))
    .replace("#66a732", hex(p.primary-light))
    .replace("#c1d1b9", hex(p.tint))
    // Inner cutouts
    .replace("fill:#fff", "fill:" + hex(p.highlight))
    // 9-stop medallion / floral gradient (dark -> light)
    .replace("#d65f9b", mix(0%))
    .replace("#d6619c", mix(4%))
    .replace("#d868a0", mix(14%))
    .replace("#dd7ead", mix(36%))
    .replace("#de82af", mix(44%))
    .replace("#e192b8", mix(62%))
    .replace("#e294ba", mix(68%))
    .replace("#e49fc0", mix(86%))
    .replace("#e5a3c2", mix(100%))

  bytes(svg)
}
