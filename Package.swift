// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.9, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.9"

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
        binary("VaradhiCore.xcframework", "VaradhiCore", "0df3a30e48fb0c1cce5d282d07edf8eaf90c7ec271b31ad5420535c4441b2635"),
        binary("Varadhi.xcframework", "Varadhi", "b65f0b381f0ce3d7ae86ae433ae84311d07c31cf12d52d05338e6b62457c20b8"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "b955e13282deffd8399a6cae046597aa8965dc66c0168f657dd1ddad6715f62e"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "135f5882574d43d996a0a7a57389a6556f5b78f58256f649fb7e9ff30e986df0"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "6270d58d46318b87523a6efc99a923af2a604bdc6f7829b18ae7ca61d007ca18"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
