// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "AnyThinkMediationLingYeAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "AnyThinkMediationLingYeAdapter",
            targets: ["AnyThinkMediationLingYeAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/taku-packages/AnyThinkiOS_SPM.git", from: "6.5.45"),
        .package(url: "https://gitee.com/XJCode250323489/LYAdMobSDK.git", exact: "3.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkLingYeAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/AnyThink_Release/iosnetwork_2/AnyThinkLingYeAdapter/30000.2.0/AnyThinkLingYeAdapter-30000.2.0.zip",
            checksum: "13bb8002aa405599705801cb256f73ffa6b6ed289254752e7777e1a5965dab93"
        ),
        .target(
            name: "AnyThinkMediationLingYeAdapterTarget",
            dependencies: [
                "AnyThinkLingYeAdapter",
                .product(name: "AnyThinkiOS", package: "AnyThinkiOS_SPM"),
                .product(name: "LYAdMobSDK", package: "LYAdMobSDK")
            ],
            path: "Sources/AnyThinkMediationLingYeAdapterTarget"
        )
    ]
)
