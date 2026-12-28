# Varadhi for iOS

Binary Swift package of the [Varadhi](https://varadhi.dev) iOS SDK, version **1.0.0-rc.19**.
Varadhi is MCP for mobile apps: it connects your app's tools to the assistants your users already
use, with on-device consent.

## Install

Xcode: **File → Add Package Dependencies…** → `https://github.com/TigerManOnFire/varadhi-ios`, rule
**Exact Version** `1.0.0-rc.19`. Or in `Package.swift`:

```swift
.package(url: "https://github.com/TigerManOnFire/varadhi-ios", exact: "1.0.0-rc.19")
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
git clone --depth 1 --branch 1.0.0-rc.19 https://github.com/TigerManOnFire/varadhi-ios ~/varadhi-ios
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
| `VaradhiCore.xcframework.zip` | `25e3a72671ca0ce7bebbe1f39e23626d6ab4f71d5e987ceed4515267af4f73c9` |
| `Varadhi.xcframework.zip` | `ba7ea061e1b61e2a44704ef0fa0ca76339f1d05ed4a05cb93f4ac4b592ac0ab8` |
| `VaradhiIntents.xcframework.zip` | `0e702c207d90db9ce876dc53708a64ef37f956761bd2fb223d6d5ba911b462ad` |
| `VaradhiDeclare.xcframework.zip` | `d2e900d271131ee75d0012ac0260df5db522047d670a4108d79b643b83fb08e2` |
| `VaradhiTools.artifactbundle.zip` | `4fc139a07a5d831106b1736c6850571c97756d81fb17afd60366080e754c76a6` |

The guide lives at <https://varadhi.dev>. This repository holds only the generated
`Package.swift`, the plugins' entry points (`Plugins/`, a few lines each that run the tools),
this README and the licence; each release attaches the zips. The SDK is distributed in binary form
only.

Licence: the Varadhi SDK License ([`LICENSE.md`](LICENSE.md),
<https://varadhi.dev/legal/sdk-license/>). Free to use; not open source.
