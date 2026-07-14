import SwiftUI

public struct TrustGlass: ViewModifier {
    private let theme: any TrustTheme
    private let radius: CGFloat

    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    public init(theme: any TrustTheme, radius: CGFloat? = nil) {
        self.theme = theme
        self.radius = radius ?? theme.chromeRadius
    }

    public func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: radius, style: .continuous)
        return content
            .background {
                if reduceTransparency {
                    shape.fill(theme.opaqueSurface)
                } else {
                    #if os(iOS)
                    if #available(iOS 26.0, *) {
                        shape.fill(.clear).glassEffect(.regular, in: shape)
                    } else {
                        shape.fill(.ultraThinMaterial)
                    }
                    #else
                    shape.fill(.thinMaterial)
                    #endif
                }
            }
            .overlay(shape.stroke(.white.opacity(reduceTransparency ? 0 : 0.5), lineWidth: 0.5))
            .clipShape(shape)
    }
}

public struct TrustOpaqueSurface: ViewModifier {
    private let theme: any TrustTheme
    private let radius: CGFloat

    public init(theme: any TrustTheme, radius: CGFloat? = nil) {
        self.theme = theme
        self.radius = radius ?? theme.contentRadius
    }

    public func body(content: Content) -> some View {
        content
            .background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(theme.opaqueSurface))
    }
}

public struct TrustAtmosphere: View {
    private let theme: any TrustTheme

    public init(theme: any TrustTheme) {
        self.theme = theme
    }

    public var body: some View {
        LinearGradient(
            colors: [theme.atmosphereStart, theme.atmosphereEnd],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

public extension View {
    func trustGlass(_ theme: any TrustTheme, radius: CGFloat? = nil) -> some View {
        modifier(TrustGlass(theme: theme, radius: radius))
    }

    func trustSurface(_ theme: any TrustTheme, radius: CGFloat? = nil) -> some View {
        modifier(TrustOpaqueSurface(theme: theme, radius: radius))
    }

    func trustFlatten() -> some View {
        drawingGroup()
    }
}
