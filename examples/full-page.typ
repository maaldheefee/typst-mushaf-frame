#import "/lib.typ": mushaf-frame, ornamental-divider

#set page(width: 148mm, height: 210mm, margin: 8mm, fill: white)
#set text(size: 12pt)

#mushaf-frame(
  theme: "emerald",
  border-width: 30pt,
  inset-x: 16pt,
  inset-y: 14pt,
  dir: ltr,
  content-w => {
    stack(
      dir: ttb,
      spacing: 12pt,
      align(center, text(size: 16pt, weight: "bold", fill: rgb("#165b41"))[Full-Page Ceremonial Frame]),
      ornamental-divider(width: content-w, theme: "emerald"),
      align(center, text(size: 10.5pt, fill: luma(60))[
        Set `height: 100%` (the default) to fill the page margins automatically.
        Pass a callback `content-w => ...` to receive the exact inner content width.
      ]),
    )
  },
)
