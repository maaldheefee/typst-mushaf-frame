#import "/lib.typ": mushaf-frame, ornamental-divider, themes

#set page(width: 210mm, height: auto, margin: 10mm, fill: white)
#set text(size: 11pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  ..themes.keys().map(name => {
    mushaf-frame(
      theme: name,
      height: 52mm,
      border-width: 22pt,
      inset-x: 10pt,
      inset-y: 8pt,
      dir: ltr,
    )[
      #align(center)[
        #text(size: 12pt, weight: "bold")[Theme: #raw(name)]
        #v(3pt)
        #ornamental-divider(theme: name)
        #v(2pt)
        #text(size: 9pt, fill: luma(90))[9-slice vector border preset]
      ]
    ]
  }),
)
