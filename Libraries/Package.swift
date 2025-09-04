// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

enum Module: String {
  case camera = "CameraFeature"
  case feedbackGeneratorClient = "FeedbackGeneratorClient"
  case fullscreenPopup = "FullscreenPopup"
  case mainFlow = "MainFlowFeature"
  case qrCodeClient = "QRCodeClient"
  case qrCode = "QRCodeFeature"
  case resources = "Resources"
  case utility = "Utility"
}

let architecture = Target.Dependency.product(
  name: "ComposableArchitecture",
  package: "swift-composable-architecture"
)

let targets: [Target] = [
  .target(
    name: .camera,
    dependencies: [
      architecture,
      .dependency(.fullscreenPopup),
      .dependency(.resources)
    ]
  ),
  .target(
    name: .feedbackGeneratorClient,
    dependencies: [
      architecture
    ]
  ),
  .target(
    name: .fullscreenPopup,
    dependencies: [
      .product(
        name: "PopupView",
        package: "PopupView"
      )
    ]
  ),
  .target(
    name: .mainFlow,
    dependencies: [
      .dependency(.camera),
      .dependency(.qrCode),
      .dependency(.resources),
      .dependency(.utility),
      architecture
    ]
  ),
  .target(
    name: .qrCodeClient,
    dependencies: [
      architecture,
      .product(
        name: "EFQRCode",
        package: "EFQRCode"
      )
    ]
  ),
  .target(
    name: .qrCode,
    dependencies: [
      architecture,
      .dependency(.feedbackGeneratorClient),
      .dependency(.qrCodeClient),
      .dependency(.resources)
    ]
  ),
  .target(
    name: Module.resources.rawValue,
    exclude: ["swiftgen.yml"]
  ),
  .target(
    name: .utility
  )
]

let package = Package(
  name: "Libraries",
  defaultLocalization: "en",
  platforms: [.iOS(.v16)],
  products: targets
    .map { .library(name: $0.name, targets: [$0.name]) },
  dependencies: [
    .package(
      url: "https://github.com/pointfreeco/swift-composable-architecture",
      from: "1.22.1"
    ),
    .package(
      url: "https://github.com/exyte/PopupView",
      from: "4.1.11"
    ),
    .package(
      url: "https://github.com/EFPrefix/EFQRCode.git",
        .upToNextMinor(from: "7.0.3")
    )
  ],
  targets: targets
)

extension Target {
  static func target(
    name: Module,
    dependencies: [PackageDescription.Target.Dependency] = [],
    resources: [PackageDescription.Resource]? = nil
  ) -> Target {
    Target.target(
      name: name.rawValue,
      dependencies: dependencies,
      resources: resources
    )
  }
}

extension Target.Dependency {
  static func dependency(_ module: Module) -> Target.Dependency {
    Target.Dependency(stringLiteral: module.rawValue)
  }
}
