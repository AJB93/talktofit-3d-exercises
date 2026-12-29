// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "talktofit-3d-exercises",
  platforms: [.iOS(.v18), .macCatalyst(.v18)],
  products: [
    .library(name: "ExerciseAnimationKit", targets: ["ExerciseAnimationKit"])
  ],
  targets: [
    .target(
      name: "ExerciseAnimationKit",
      path: "swift/Sources/ExercisePlayer",
      swiftSettings: [.swiftLanguageMode(.v5)]
    ),
    .testTarget(
      name: "ExercisePlayerTests",
      dependencies: ["ExerciseAnimationKit"],
      path: "swift/Tests/ExercisePlayerTests",
      swiftSettings: [.swiftLanguageMode(.v5)]
    ),
  ]
)
