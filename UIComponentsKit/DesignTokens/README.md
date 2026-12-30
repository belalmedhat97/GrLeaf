# UIComponentsKit design tokens

Import [UIComponentsKit.tokens.json](UIComponentsKit.tokens.json) into a tool supporting the [DTCG 2025.10 format](https://www.designtokens.org/tr/2025.10/format/) and [color module](https://www.designtokens.org/tr/2025.10/color/).

The package's Swift declarations and asset catalogs remain authoritative. Run these commands from UIComponentsKit with Python 3.9 or newer. No third-party dependencies are required.

- Run `python3 DesignTokens/catalog.py` to validate the exported types, names, aliases and values and compare the file with the native definitions.
- Run `python3 DesignTokens/catalog.py --write` after editing native tokens. Review the JSON diff before committing it. The exporter reads the current Swift declaration patterns. Update the parser when changing those patterns.

## Mapping

- Color roles reference the palette. Display P3 and sRGB components retain their source color space. The neutral gray swatch uses equal sRGB channels. Chat appearance variants are separate light and dark groups. Select the corresponding group in the consuming tool.
- One logical iOS point maps to one design px, independent of screen scale. Arithmetic component dimensions export as evaluated values.
- Inter uses a fontFamily token and numeric fontWeight tokens. Italic selection, PostScript names, image resources and font registration stay in Swift. The package does not define complete typography composites with line height and letter spacing.
- The check covers this package's exported subset. It does not validate arbitrary third-party DTCG files or enforce token usage in view code.
