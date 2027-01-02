# Varadhi for iOS

Binary Swift package of the [Varadhi](https://varadhi.dev) iOS SDK, version **1.0.0-rc.20**.
Varadhi is MCP for mobile apps: it connects your app's tools to the assistants your users already
use, with on-device consent.

## Install

Xcode: **File → Add Package Dependencies…** → `https://github.com/TigerManOnFire/varadhi-ios`, rule
**Exact Version** `1.0.0-rc.20`. Or in `Package.swift`:

```swift
.package(url: "https://github.com/TigerManOnFire/varadhi-ios", exact: "1.0.0-rc.20")
```

| Product | Link it when |
|---|---|
| `Varadhi` | Always: the runtime, Keychain and Secure Enclave keys, stores, and the SwiftUI consent views |
| `VaradhiCore` | Always: handlers use its `JSONValue`, `ToolArgumentError` and `ToolCallContext` |
| `VaradhiIntents` | You expose your tools to Siri and Shortcuts through generated App Intents |
| `VaradhiDeclare` | Only in the target or file that declares your manifest (often a test target) |

Requirements: iOS 17 or later, Xcode 16 or later. The frameworks are dynamic, built with library
evolution (iOS device arm64, simulator arm64 and x86_64), and carry their own localized strings.
They are unsigned. Public enums may gain cases in later versions: a `switch` over one needs
`@unknown default`.

## Code generators

`varadhi-manifest` (a VaradhiDeclare declaration → manifest JSON) and `varadhi-appintents`
(manifest → App Intents source) run on your Mac as command plugins of this package. Clone it once
at the version your app uses, then run them from your app's directory:

```bash
git clone --depth 1 --branch 1.0.0-rc.20 https://github.com/TigerManOnFire/varadhi-ios ~/varadhi-ios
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
| `VaradhiCore.xcframework.zip` | `1057d60d93bc4c80aed7dfdb0cc0e6d571a419994e39cae1993d51341fd5e429` |
| `Varadhi.xcframework.zip` | `1100aba60b6922df7a0f07386047d392885add54253c15d07e9aa44396ce79e1` |
| `VaradhiIntents.xcframework.zip` | `cd772336359d0da96436f76a24e649398b18852513f97b0d848a2de33e24993d` |
| `VaradhiDeclare.xcframework.zip` | `fe76e0efc0c0c72185ec55cb3fa8a385aaa303010ead6002bcf956aa1834f0c4` |
| `VaradhiTools.artifactbundle.zip` | `178bc1f1cce982e54712af34c0515d939007de82a0e779d4691e72f93ea38989` |

The guide lives at <https://varadhi.dev>. This repository holds only the generated
`Package.swift`, the plugins' entry points (`Plugins/`, a few lines each that run the tools),
this README and the licence; each release attaches the zips. The SDK is distributed in binary form
only.

Licence: the Varadhi SDK License ([`LICENSE.md`](LICENSE.md),
<https://varadhi.dev/legal/sdk-license/>). Free to use; not open source.
