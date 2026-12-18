// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.12, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.12"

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
        binary("VaradhiCore.xcframework", "VaradhiCore", "8a2f7b30942361499484a2b8174c2e2e74722786c53bc4646c69ecd58d7c3435"),
        binary("Varadhi.xcframework", "Varadhi", "e1cfb9bd6948b7fa8df0ae0b4f6275e7afc166bfa4642777cacfafe84a6798ad"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "6e3f05833584683be11698435def61c88db201b893be778295ad763f5635991e"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "0bacaed60005d926c9b405445d443336655120f2593dea15bdf96adae018abe7"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "a08ce6935eced835bb58c3784956d9a1c821e1734c6b755ae5f6c52ca7907818"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
