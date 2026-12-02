// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "flutter_voice_processor",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "flutter-voice-processor",
            targets: ["flutter_voice_processor"]
        )
    ],
    dependencies: [
        .package(
            name: "FlutterFramework",
            path: "../FlutterFramework"
        ),
        .package(
            url: "https://github.com/Picovoice/ios-voice-processor.git",
            .upToNextMinor(from: "1.2.0")
        )
    ],
    targets: [
        .target(
            name: "flutter_voice_processor",
            dependencies: [
                .product(
                    name: "FlutterFramework",
                    package: "FlutterFramework"
                ),
                .product(
                    name: "ios_voice_processor",
                    package: "ios-voice-processor"
                )
            ]
        )
    ]
)
