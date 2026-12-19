// swift-tools-version:6.0
// Varadhi iOS SDK 1.0.0-rc.14, binary distribution (generated for each release; do not edit by hand).
import PackageDescription

let repo = "TigerManOnFire/varadhi-ios"
let version = "1.0.0-rc.14"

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
        binary("VaradhiCore.xcframework", "VaradhiCore", "b559f10155ef41765b8d413a645aa95e9391acf3e552577a911ca84e8407adb4"),
        binary("Varadhi.xcframework", "Varadhi", "1bf159f5e74a45eee229df3ad3310de5c8da287d4f43aa2d3af1ca4019dee553"),
        binary("VaradhiIntents.xcframework", "VaradhiIntents", "22e94db15a52039086272ec81b34c3ef3f45bb3e12a3aba338ec7e97b81bf02e"),
        binary("VaradhiDeclare.xcframework", "VaradhiDeclare", "f751d427b260308c275fca9b0b893e75315977d6b1422bfb5d3415613f9ffba8"),
        // The code generators (macOS, universal): run through the two command plugins.
        binary("VaradhiTools.artifactbundle", "VaradhiTools", "932a2b19a657988660f5b25c1592a954d6f8b3d11fc5992bec10f9cd3e77bc08"),
        command("VaradhiManifest", verb: "varadhi-manifest",
                "Print the manifest of a VaradhiDeclare declaration (varadhi-manifest <Declaration.swift> -o manifest.json)"),
        command("VaradhiAppIntents", verb: "varadhi-appintents",
                "Generate App Intents for Siri and Shortcuts from a manifest (varadhi-appintents <manifest.json> -o Output.swift)"),
    ]
)
