// divider.typ — Subtle ornamental rule divider matching mushaf-frame themes.

#import "themes.typ": resolve-theme

/// Render a centered ornamental hairline divider with a decorative center glyph.
///
/// - `width` (length | relative): Total width of the divider.
/// - `theme` (str | dictionary): Theme preset or palette dictionary (used when `color` is `auto`).
/// - `color` (auto | color): Explicit paint override for the divider.
/// - `symbol` (content | str): Center ornament glyph (default `"✦"`).
/// - `stroke-width` (length): Thickness of the flanking rules.
/// - `height` (length): Vertical box height.
/// -> content
#let ornamental-divider(
  width: 100%,
  theme: "gold",
  color: auto,
  symbol: "✦",
  stroke-width: 0.75pt,
  height: 14pt,
) = {
  let accent = if color == auto {
    resolve-theme(theme).accent
  } else {
    color
  }

  layout(available => {
    let resolved-w = if type(width) == relative {
      available.width * (width.ratio / 100%) + width.length
    } else if type(width) == ratio {
      available.width * (width / 100%)
    } else {
      width
    }
    let half = calc.max(0pt, (resolved-w - 28pt) / 2)

    block(width: resolved-w, height: height)[
      #set align(center + horizon)
      #stack(
        dir: ltr,
        spacing: 8pt,
        box(width: half, height: height, align(horizon, line(length: 100%, stroke: stroke-width + accent.lighten(30%)))),
        box(width: 12pt, height: height, align(center + horizon, text(size: 11pt, fill: accent, top-edge: "bounds", bottom-edge: "bounds")[#symbol])),
        box(width: half, height: height, align(horizon, line(length: 100%, stroke: stroke-width + accent.lighten(30%)))),
      )
    ]
  })
}
