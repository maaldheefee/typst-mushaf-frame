// frame.typ — 9-slice ornamental Mushaf border frame.

#import "themes.typ": themed-svg-bytes

/// Render a 9-slice ornamental Mushaf frame around `body`.
///
/// The frame extracts the four corners and seamlessly tiles the four edges of
/// the vector border SVG so corners never distort at any aspect ratio.
///
/// - `body` (content | function): Inner content, or a function `content-w => content`
///   receiving the resolved inner content width (useful for width-aware Quran renderers).
/// - `theme` (str | dictionary): Preset name (`"classic"`, `"gold"`, `"emerald"`,
///   `"royal"`, `"sepia"`, `"monochrome"`) or custom color dictionary.
/// - `border-width` (length): Thickness of the ornamental border band.
/// - `width` (length | relative): Outer width of the frame (defaults to `100%`).
/// - `height` (auto | length | relative): Outer height of the frame.
///   Use `100%` (default) for a full-page frame, or `auto` to hug the content height.
/// - `bg-color` (color): Fill behind the inner content area.
/// - `inset-x` (length): Horizontal padding inside the ornamental border.
/// - `inset-y` (length): Vertical padding inside the ornamental border.
/// - `content-align` (alignment): Alignment of the inner content inside the frame.
/// - `dir` (direction): Text direction restored for inner content (`rtl` or `ltr`).
/// -> content
#let mushaf-frame(
  theme: "classic",
  border-width: 34pt,
  width: 100%,
  height: 100%,
  bg-color: white,
  inset-x: 18pt,
  inset-y: 16pt,
  content-align: center + horizon,
  dir: rtl,
  body,
) = {
  let svg-bytes = themed-svg-bytes(theme)

  // Force structural alignment to top-left so the 9-slice grid never shifts in RTL.
  set align(top + left)
  set text(dir: ltr)

  let slice-y = 0.30
  let slice-x = 0.305
  let img-w = border-width / slice-x
  let img-h = border-width / slice-y

  let extract(w, h, dx, dy) = {
    box(
      width: w,
      height: h,
      clip: true,
      place(
        top + left,
        dx: dx,
        dy: dy,
        image(svg-bytes, format: "svg", width: img-w, height: img-h, fit: "stretch"),
      ),
    )
  }

  let tl = extract(border-width, border-width, 0pt, 0pt)
  let tr = extract(border-width, border-width, -(img-w - border-width), 0pt)
  let bl = extract(border-width, border-width, 0pt, -(img-h - border-width))
  let br = extract(border-width, border-width, -(img-w - border-width), -(img-h - border-width))

  let edge-w = img-w - (border-width * 2)
  let edge-h = img-h - (border-width * 2)

  let round-edge(length, natural-len, thickness, is-horizontal, dx, dy) = {
    if length <= 0pt { return none }
    let n = int(calc.max(1, calc.round(length / natural-len)))
    let new-len = length / n
    let scale-factor = (new-len / natural-len) * 100%

    let scaled-tile = if is-horizontal {
      scale(x: scale-factor, y: 100%, origin: top + left, reflow: true, extract(natural-len, thickness, dx, dy))
    } else {
      scale(x: 100%, y: scale-factor, origin: top + left, reflow: true, extract(thickness, natural-len, dx, dy))
    }

    stack(
      dir: if is-horizontal { ltr } else { ttb },
      ..array.range(n).map(_ => box(
        width: if is-horizontal { new-len } else { thickness },
        height: if is-horizontal { thickness } else { new-len },
        clip: true,
        scaled-tile,
      )),
    )
  }

  layout(available => {
    let total-w = if type(width) == relative {
      available.width * (width.ratio / 100%) + width.length
    } else if type(width) == ratio {
      available.width * (width / 100%)
    } else {
      width
    }

    let inner-w = calc.max(1pt, total-w - (border-width * 2))
    let content-w = calc.max(1pt, inner-w - (inset-x * 2))

    let rendered-body = {
      set text(dir: dir)
      if type(body) == function {
        body(content-w)
      } else {
        body
      }
    }

    let total-h = if height == auto {
      let measured = measure(block(width: content-w, rendered-body)).height
      measured + (inset-y * 2) + (border-width * 2)
    } else if type(height) == relative {
      available.height * (height.ratio / 100%) + height.length
    } else if type(height) == ratio {
      available.height * (height / 100%)
    } else {
      height
    }

    let inner-h = calc.max(1pt, total-h - (border-width * 2))
    let overlap = 0.4 * border-width

    let top-edge = round-edge(inner-w, edge-w, border-width, true, -border-width, 0pt)
    let bot-edge = round-edge(inner-w, edge-w, border-width, true, -border-width, -(img-h - border-width))
    let left-edge = round-edge(inner-h, edge-h, border-width, false, 0pt, -border-width)
    let right-edge = round-edge(inner-h, edge-h, border-width, false, -(img-w - border-width), -border-width)

    let content-block = block(
      width: inner-w,
      height: inner-h,
      inset: (x: inset-x, y: inset-y),
      {
        set text(dir: dir)
        align(content-align, block(width: content-w, {
          set align(top + center)
          rendered-body
        }))
      },
    )

    block(width: total-w, height: total-h, breakable: false)[
      #place(
        top + left,
        dx: border-width - overlap,
        dy: border-width - overlap,
        rect(
          width: inner-w + (overlap * 2),
          height: inner-h + (overlap * 2),
          fill: bg-color,
          stroke: none,
        ),
      )
      #grid(
        align: top + left,
        columns: (border-width, inner-w, border-width),
        rows: (border-width, inner-h, border-width),
        tl, top-edge, tr,
        left-edge, content-block, right-edge,
        bl, bot-edge, br,
      )
    ]
  })
}
