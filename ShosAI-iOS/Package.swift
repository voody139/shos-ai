// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ShosAI",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "ShosAI", targets: ["ShosAI"])
    ],
    targets: [
        .target(name: "ShosAI", path: "ShosAI")
    ]
)
