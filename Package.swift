// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.15, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.15"

func binary(_ file: String, _ name: String, _ checksum: String) -> Target {
    .binaryTarget(
        name: name,
        url: "https://github.com/\(repo)/releases/download/\(version)/\(file).zip",
        checksum: checksum
    )
}

func command(_ name: String, verb: String, _ description: String) -> Target {
    .plugin(name: name, capability: .command(intent: .custom(verb: verb, description: description)),
            dependencies: ["VaradhiTools"], path: "Plugins/\(name)")
}

let package = Package(
    name: "Varadhi",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "VaradhiCore", targets: ["VaradhiCore"]),
        .library(name: "Varadhi", targets: ["Varadhi", "VaradhiCore"]),
        .library(name: "VaradhiIntents", targets: ["VaradhiIntents", "Varadhi", "VaradhiCore"]),
        .library(name: "VaradhiDeclare", targets: ["VaradhiDeclare", "VaradhiCore"]),
        .plugin(name: "VaradhiManifest", targets: ["VaradhiManifest"]),
        .plugin(name: "VaradhiAppIntents", targets: ["VaradhiAppIntents"]),
    ],
    targets: [
        binary("VaradhiCore.xcframework", "VaradhiCore", "f542b5c065344781bde0185759f2fdf26a6096e2fea1c94b028c6f677d081ad0"),
        binary("Varadhi.xcframework", "Varadhi", "35e8733dd6d56706084a338693d04fb7f2c2ea5efb80dfc9c8f621d928e0141f"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "466e03812024b90a66e0c100818487b72d0997eb9f38d2e31e5099ed86327371"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "068c7e6f845ace59b44fc7d232e271067726e952cb1da53da9136f2a7f28d2ed"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "da248abb6cbd64484f50764999d8aa13bcc78ce8dfd6b15c1777d1ae18e10d55"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
