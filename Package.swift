// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Salah",
    platforms: [.macOS("15.0")],
    targets: [.executableTarget(name: "Salah", path: "Sources/Salah")]
)
