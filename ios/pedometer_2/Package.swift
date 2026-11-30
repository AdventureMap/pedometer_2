// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "pedometer_2",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "pedometer-2", targets: ["pedometer_2"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "pedometer_2",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            linkerSettings: [
                .linkedFramework("CoreMotion")
            ]
        )
    ]
)
