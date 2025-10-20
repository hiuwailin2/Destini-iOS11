// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "ExamEconomicsHKDSE",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "ExamEconomicsHKDSE",
            targets: ["ExamEconomicsHKDSE"]
        )
    ],
    targets: [
        .target(
            name: "ExamEconomicsHKDSE",
            resources: [
                // Add image assets here in future versions
            ]
        ),
        .testTarget(
            name: "ExamEconomicsHKDSETests",
            dependencies: ["ExamEconomicsHKDSE"]
        )
    ]
)
