// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.11, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.11"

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
        binary("VaradhiCore.xcframework", "VaradhiCore", "b4f37a26195ba5441aac0e45804cdae4a8dac7fda382c275a94287bf84d9678b"),
        binary("Varadhi.xcframework", "Varadhi", "ea6eca9e96a5a541cd619241f7876efae87d02486fa15653d13c9b2cea28e0ca"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "67d38cf91c0a4d86993b26e8f45ee8fdeecf56b6d29eeb207e29362ab1f6c1f2"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "af8c2d278d8863942eb091d5d0281eaf93345a6c46bf4406baf3d05eb3cf8165"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "7077096c2747bab9732cee5872321fd1c1f5a3fef59bdea74ed9e9b4802e5698"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
