# mushaf-frame

Ornamental 9-slice Mushaf border frame and matching dividers for Typst, with built-in and custom color schemes.

## Features

- **Crisp 9-slice vector tiling:** Corners never stretch or distort at any page size or aspect ratio.
- **Dynamic SVG color themes:** Built-in presets (`"classic"`, `"gold"`, `"emerald"`, `"royal"`, `"sepia"`, `"monochrome"`, `"print"`) plus custom palette dictionaries.
- **Full-page or content-hugging:** Set `height: 100%` for ceremonial full-page frames or `height: auto` for callout cards.
- **RTL & LTR safe:** Preserves structural alignment regardless of document direction.

## Usage

```typst
#import "@local/mushaf-frame:0.1.0": mushaf-frame, ornamental-divider

#set page(paper: "a4", margin: 8mm)

#mushaf-frame(theme: "emerald", border-width: 34pt)[
  = Surah Al-Fatihah
  #ornamental-divider(theme: "emerald")
  Your content here.
]
```

### Width-Aware Callback Form

Pass a function `content-w => ...` when inner components need the exact resolved inner content width:

```typst
#mushaf-frame(theme: "gold", content-w => {
  // content-w is the inner printable width in pt
  ornamental-divider(width: content-w, theme: "gold")
})
```

### Custom Color Scheme

```typst
#mushaf-frame(
  theme: (
    primary: rgb("#2b4c7e"),
    accent: rgb("#c49a3a"),
    outline: rgb("#1d2b44"),
  ),
)[
  Custom-themed frame!
]
```

## Examples

See [examples/README.md](examples/README.md) for rendered previews of all built-in themes and custom palettes.

## Related

- [mushaf-page-border](https://github.com/maaldheefee/mushaf-page-border) — Original HTML/CSS `border-image` version of this border.
- [typst-mushaf](https://github.com/maaldheefee/typst-mushaf) — Madinah Mushaf Quran rendering for Typst.
