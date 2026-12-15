> **DRAFT — pending counsel review.** This text has not been reviewed by a lawyer. It states the
> intended terms; the final licence may change before the first stable release.

# Varadhi SDK License

Version 1.0 (draft). Copyright (c) 2026 Varadhi. All rights reserved.

This licence covers the Varadhi software development kits and tools as distributed in binary or
compiled form, including the npm packages `@varadhihq/core`, `@varadhihq/react-native` and
`varadhi`, the Android artifacts published under the Maven group `dev.varadhi`, and the Varadhi iOS
Swift package (together, the "SDK"). "Varadhi", "we" and "us" mean the operator of Varadhi named
above (Varadhi; the operator's registered legal name will replace this once it exists). "You" means the person or organisation using the SDK.

The Varadhi protocol specification is not covered by this licence; it is published under its own
open licence.

## 1. Licence grant

Subject to the terms below, we grant you a worldwide, royalty-free, non-exclusive,
non-transferable licence to:

1. install and use the SDK to develop, build, test and operate applications ("Your Apps") that
   connect to relays implementing the Varadhi protocol ("Varadhi-compatible relays"), whether
   operated by us, by you or by anyone else;
2. embed the SDK, unmodified and in the compiled form we distribute, in Your Apps, and distribute
   it to end users as part of Your Apps, in source or object form of Your Apps, for free or for a
   fee; and
3. use the `varadhi` command-line tool to prepare, sign, check and operate Your Apps' Varadhi
   integration.

The parts of the SDK that we distribute as source code so that a build system can compile them
against your app (for example the React Native / Expo native bridge files) may be modified as
needed to build Your Apps; such modified files remain subject to this licence.

## 2. Restrictions

Except as expressly allowed in section 1 or by applicable law that cannot be excluded by contract,
you may not:

1. reverse engineer, decompile, disassemble, deobfuscate or otherwise attempt to derive the source
   code, internal structure or algorithms of the SDK;
2. redistribute, sublicense, sell, rent, lease or lend the SDK, or make it available to others,
   other than as embedded in Your Apps;
3. publish the SDK or any part of it as a standalone library, package, framework or development
   kit, or use it to build a product that competes with or substitutes for the SDK;
4. use the SDK in an application that connects to a relay that is not a Varadhi-compatible relay,
   or circumvent the consent, permission or security checks the SDK performs; or
5. remove, alter or obscure any licence, copyright or other notice in the SDK.

## 3. Ownership

The SDK is licensed, not sold. We and our licensors keep all rights, title and interest in the
SDK, including all intellectual property rights. No rights are granted other than those expressly
stated in this licence. You own Your Apps, excluding the SDK.

## 4. Third-party components

The SDK may include or depend on third-party components distributed under their own licences.
Those licences govern those components, and nothing in this licence limits your rights under them.

## 5. Feedback

If you send us suggestions or feedback about the SDK, we may use them without obligation to you.

## 6. Termination

This licence ends automatically if you breach it. On termination you must stop using and
distributing the SDK, except that copies of Your Apps already distributed to end users before
termination may continue to be used by those end users. Sections 2, 3, 7, 8 and 9 survive
termination.

## 7. No warranty

THE SDK IS PROVIDED "AS IS" AND "AS AVAILABLE", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE,
TITLE AND NON-INFRINGEMENT. WE DO NOT WARRANT THAT THE SDK WILL BE UNINTERRUPTED, ERROR-FREE OR
SECURE, OR THAT ANY RELAY WILL BE AVAILABLE.

## 8. Limitation of liability

TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT WILL VARADHI OR ITS LICENSORS BE
LIABLE FOR ANY INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL, EXEMPLARY OR PUNITIVE DAMAGES, OR FOR
ANY LOSS OF PROFITS, REVENUE, DATA OR GOODWILL, ARISING OUT OF OR IN CONNECTION WITH THE SDK OR THIS
LICENCE, HOWEVER CAUSED AND UNDER ANY THEORY OF LIABILITY, EVEN IF ADVISED OF THE POSSIBILITY OF
SUCH DAMAGES. WHERE LIABILITY CANNOT BE EXCLUDED, IT IS LIMITED TO THE GREATER OF THE AMOUNT YOU
PAID US FOR THE SDK (WHICH IS NOTHING UNDER THIS LICENCE) AND 100 US DOLLARS.

## 9. General

We may publish new versions of this licence. Each release of the SDK is governed by the licence
that accompanies it. If any provision of this licence is held unenforceable, the rest remains in
effect. This licence is the entire agreement between you and us about the SDK. [Governing law and
venue: to be set by counsel.]
