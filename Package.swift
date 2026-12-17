// swift-tools-version: 6.1
import PackageDescription

// Set SKIP_ZERO=1 to build without Skip libraries
let zero = Context.environment["SKIP_ZERO"] != nil
let skipstone = !zero ? [Target.PluginUsage.plugin(name: "skipstone", package: "skip")] : []

let package = Package(
    name: "skipapp-bookings",
    defaultLocalization: "en",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9), .macCatalyst(.v16)],
    products: [
        .library(name: "TravelBookingsApp", type: .dynamic, targets: ["TravelBookings"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.4.0"),
        .package(url: "https://github.com/skiptools/skip-ui.git", from: "1.0.0")
    ],
    targets: [
        .target(name: "TravelBookings", dependencies: (zero ? [] : [.product(name: "SkipUI", package: "skip-ui")]), resources: [.process("Resources")], plugins: skipstone),
        .testTarget(name: "TravelBookingsTests", dependencies: ["TravelBookings"] + (zero ? [] : [.product(name: "SkipTest", package: "skip")]), resources: [.process("Resources")], plugins: skipstone),
    ]
)
