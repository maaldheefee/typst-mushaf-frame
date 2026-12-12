# Examples

Rendered examples for `mushaf-frame`. Compile any example from the repository root:

```bash
typst compile --root . examples/themes-showcase.typ
```

## Built-in Color Themes

Source: [themes-showcase.typ](themes-showcase.typ)

All seven built-in presets (`"classic"`, `"gold"`, `"emerald"`, `"royal"`, `"sepia"`, `"monochrome"`, `"print"`), dynamically remapped from the single vector border SVG:

![Built-in Color Themes](images/themes-showcase.png)

## Full-Page Ceremonial Frame

Source: [full-page.typ](full-page.typ)

Default `height: 100%` fills the printable page area and passes the resolved inner `content-w` to a callback:

![Full-Page Ceremonial Frame](images/full-page.png)

## Custom Color Palette & Auto-Height Box

Source: [custom-theme.typ](custom-theme.typ)

Pass a custom color dictionary (`primary`, `accent`, and optional `outline`, `tint`, `highlight`) with `height: auto` to wrap content-sized callout cards:

![Custom Color Palette](images/custom-theme.png)
