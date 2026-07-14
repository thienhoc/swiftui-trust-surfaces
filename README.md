<p align="right"><img src="assets/wi-studio-logo-black.svg" alt="Wi Studio" width="88"></p>

# SwiftUI Trust Surfaces — Wi Studio Open Lab

A small SwiftUI package for interfaces where people must understand what is known, what is uncertain and what action is safe next.

## Included

- `TrustTheme`: one semantic source for surface, canvas and accent tokens.
- `TrustGlass`: glass for functional chrome with a Reduce Transparency fallback.
- `TrustOpaqueSurface`: opaque content/trust surface that never relies on glass for legibility.
- `TrustAtmosphere`: decorative, non-interactive background atmosphere.
- `ConfidenceField` and `EvidenceRow`: simple models for source-aware review UI.

## Quickstart

Add the package in Xcode or run the tests on macOS:

```bash
swift test
```

Use the modifiers in a view:

```swift
Text("Review before saving")
    .trustSurface(CalmTrustTheme())
```

## Design rule

Glass is a chrome material, not a trust shortcut. Confidence, consent, warnings and source evidence stay on an opaque surface. When Reduce Transparency is enabled, the glass modifier collapses to the same opaque semantic surface.

The package uses availability checks for iOS 26 Liquid Glass and remains usable with a material/opaque fallback on earlier supported targets.

## License and brand

Code is Apache-2.0. Documentation is CC BY 4.0. The Wi Studio artwork in `assets/` is a brand asset and is not covered by either license.

**Wi Studio Open Lab · by Wi**
