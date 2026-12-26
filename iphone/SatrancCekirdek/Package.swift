// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "SatrancCekirdek",
  platforms: [.iOS(.v16), .macOS(.v13)],
  products: [.library(name: "SatrancCekirdek", targets: ["SatrancCekirdek"])],
  targets: [
    .target(name: "SatrancCekirdek"),
    .testTarget(name: "SatrancCekirdekTests", dependencies: ["SatrancCekirdek"]),
  ]
)
