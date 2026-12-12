#import "/lib.typ": mushaf-frame, ornamental-divider

#set page(width: 150mm, height: auto, margin: 8mm, fill: white)

#let sunset = (
  primary: rgb("#8c2f39"),
  accent: rgb("#d97706"),
  outline: rgb("#3b1c20"),
)

#mushaf-frame(
  theme: sunset,
  height: auto,
  border-width: 24pt,
  inset-x: 14pt,
  inset-y: 12pt,
  dir: ltr,
)[
  #align(center)[
    #text(size: 13pt, weight: "bold", fill: sunset.primary)[Custom Palette Dictionary]
    #v(4pt)
    #ornamental-divider(theme: sunset)
    #v(4pt)
    #text(size: 10pt, fill: luma(70))[
      Supply `primary`, `accent`, and optional `outline` / `tint` / `highlight` — all 9 floral gradient stops are interpolated automatically.
    ]
  ]
]
