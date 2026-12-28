// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.19, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.19"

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
        binary("VaradhiCore.xcframework", "VaradhiCore", "25e3a72671ca0ce7bebbe1f39e23626d6ab4f71d5e987ceed4515267af4f73c9"),
        binary("Varadhi.xcframework", "Varadhi", "ba7ea061e1b61e2a44704ef0fa0ca76339f1d05ed4a05cb93f4ac4b592ac0ab8"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "0e702c207d90db9ce876dc53708a64ef37f956761bd2fb223d6d5ba911b462ad"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "d2e900d271131ee75d0012ac0260df5db522047d670a4108d79b643b83fb08e2"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "4fc139a07a5d831106b1736c6850571c97756d81fb17afd60366080e754c76a6"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
