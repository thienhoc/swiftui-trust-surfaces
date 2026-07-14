import SwiftUI

public protocol TrustTheme {
    var accent: Color { get }
    var opaqueSurface: Color { get }
    var canvas: Color { get }
    var atmosphereStart: Color { get }
    var atmosphereEnd: Color { get }
    var chromeRadius: CGFloat { get }
    var contentRadius: CGFloat { get }
}

public struct CalmTrustTheme: TrustTheme, Sendable {
    public init() {}

    public let accent = Color(red: 0.02, green: 0.47, blue: 0.29)
    public let opaqueSurface = Color.white
    public let canvas = Color(red: 0.97, green: 0.98, blue: 0.99)
    public let atmosphereStart = Color(red: 0.93, green: 0.92, blue: 1.0)
    public let atmosphereEnd = Color(red: 1.0, green: 0.95, blue: 0.91)
    public let chromeRadius: CGFloat = 26
    public let contentRadius: CGFloat = 16
}

public func concentricRadius(parent: CGFloat, padding: CGFloat) -> CGFloat {
    max(parent - padding, 4)
}
