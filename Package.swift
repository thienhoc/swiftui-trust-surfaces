// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WiStudioTrustSurfaces",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "WiStudioTrustSurfaces", targets: ["WiStudioTrustSurfaces"])
    ],
    targets: [
        .target(name: "WiStudioTrustSurfaces"),
        .testTarget(name: "WiStudioTrustSurfacesTests", dependencies: ["WiStudioTrustSurfaces"])
    ]
)
