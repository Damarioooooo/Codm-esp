// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CODMVisualDemo",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "CODMVisualDemo", type: .dynamic, targets: ["CODMVisualDemo"]),
        .library(name: "ESPVisualOverlay", type: .dynamic, targets: ["ESPVisualOverlay"])
    ],
    targets: [
        .target(name: "CODMVisualDemo", path: "Sources/CODMVisualDemo"),
        .target(
            name: "ESPVisualOverlay",
            path: "Sources/ESPVisualOverlay",
            publicHeadersPath: "include",
            cxxSettings: [.headerSearchPath(".")]
        )
    ],
    cxxLanguageStandard: .cxx17
)
