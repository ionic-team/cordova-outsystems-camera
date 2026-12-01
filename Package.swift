// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "com.outsystems.plugins.camera",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "com.outsystems.plugins.camera",
            targets: ["OSCameraPlugin"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/apache/cordova-ios.git", branch: "master"),
        .package(url: "https://github.com/ionic-team/ion-ios-camera.git", revision: "677db3d1c4384357aca90cdd1f97fa60941b69a9")
    ],
    targets: [
        .target(
            name: "OSCameraPlugin",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "IONCameraLib", package: "ion-ios-camera")
            ],
            path: "packages/cordova-plugin/ios"
        )
    ]
)
