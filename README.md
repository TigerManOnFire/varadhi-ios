# Varadhi for iOS

Binary Swift package of the [Varadhi](https://varadhi.dev) iOS SDK, version **1.0.0-rc.15**.
Varadhi is MCP for mobile apps: it connects your app's tools to the assistants your users already
use, with on-device consent.

## Install

Xcode: **File → Add Package Dependencies…** → `https://github.com/TigerManOnFire/varadhi-ios`, rule
**Exact Version** `1.0.0-rc.15`. Or in `Package.swift`:

```swift
.package(url: "https://github.com/TigerManOnFire/varadhi-ios", exact: "1.0.0-rc.15")
```

| Product | Link it when |
|---|---|
| `Varadhi` | Always: the runtime, Keychain and Secure Enclave keys, stores, and the SwiftUI consent views |
| `VaradhiCore` | Always: handlers use its `JSONValue`, `ToolArgumentError` and `ToolCallContext` |
| `VaradhiIntents` | You expose your tools to Siri and Shortcuts through generated App Intents |
| `VaradhiDeclare` | Only in the target or file that declares your manifest (often a test target) |

Requirements: iOS 17 or later, Xcode 16 or later. The frameworks are dynamic, built with library
evolution (iOS device arm64, simulator arm64 and x86_64), and carry their own localized strings.
They are signed. Public enums may gain cases in later versions: a `switch` over one needs
`@unknown default`.

## Code generators

`varadhi-manifest` (a VaradhiDeclare declaration → manifest JSON) and `varadhi-appintents`
(manifest → App Intents source) run on your Mac as command plugins of this package. Clone it once
at the version your app uses, then run them from your app's directory:

```bash
git clone --depth 1 --branch 1.0.0-rc.15 https://github.com/TigerManOnFire/varadhi-ios ~/varadhi-ios
swift package --package-path ~/varadhi-ios --disable-sandbox varadhi-manifest \
    JournalManifest.swift -o varadhi/manifest.json
swift package --package-path ~/varadhi-ios --disable-sandbox varadhi-appintents \
    varadhi/manifest.json -o App/VaradhiIntents.swift
```

`--disable-sandbox` lets `varadhi-manifest` compile the declaration (with your Xcode's `swiftc`)
and write the output file.

## Files in each release

| File | SHA-256 (`swift package compute-checksum`) |
|---|---|
| `VaradhiCore.xcframework.zip` | `990f343affa734961a67a18ab31a3efffb2322e390deedc245032ecbc506a566` |
| `Varadhi.xcframework.zip` | `e081bf18a1b81b9263741ed4705fd87e3195d40e246a2a40e5189a3d6f13e87b` |
| `VaradhiIntents.xcframework.zip` | `3291c177570fce27e2a04d709ba33759ded6cb3da2db938713863ee32326c4b1` |
| `VaradhiDeclare.xcframework.zip` | `10734550ca1f1afb98ed5af3459efcfe437764c758525b3f78123999aefd7a52` |
| `VaradhiTools.artifactbundle.zip` | `f609ebec659949a53ffd3cc1f2fd324a145942ab479e21114e30a7c3e591f89c` |

The guide lives at <https://varadhi.dev>. This repository holds only the generated
`Package.swift`, the plugins' entry points (`Plugins/`, a few lines each that run the tools),
this README and the licence; each release attaches the zips. The SDK is distributed in binary form
only.

Licence: the Varadhi SDK License ([`LICENSE.md`](LICENSE.md),
<https://varadhi.dev/legal/sdk-license/>). Free to use; not open source.
