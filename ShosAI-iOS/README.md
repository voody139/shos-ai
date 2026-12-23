# ShosAI iOS

SwiftUI iPhone/iPad client based on the ShosAI 3.3.0 mobile experience.

## Included

- ShosAI dark mobile interface with chat, drawer, favorites, and settings tabs.
- Russian UI and ShosAI branding throughout.
- Connection settings for an OpenAI-compatible `/chat/completions` endpoint.
- Streaming model responses, stop button, local chat history, editable system prompt and user rules.
- Voice, MCP plugins, databases, account, and desktop capability sections ready for the next native integrations.
- Developer link: [@voodynn](https://t.me/voodynn).
- No donation section.

## Build

This folder is a Swift Package source layout for Xcode. Open `Package.swift` in Xcode, add an iOS App target named `ShosAI`, and include the `ShosAI` directory plus `Info.plist` in the target. Set the bundle identifier to `ai.shos.mobile`, deployment target to iOS 16.0, and signing team to your Apple Developer account.

An IPA cannot be produced on this Android device because Apple’s Xcode/iOS SDK, codesigning tools, and signing certificate are not installed here. The source is ready to build on macOS with Xcode.

The repository workflow `.github/workflows/ios-ipa.yml` runs on a GitHub-hosted macOS runner. It creates a temporary Xcode project, builds the app without signing, packages `ShosAI-3.3.0-unsigned.ipa`, and uploads both the IPA and `.xcarchive` as workflow artifacts. The unsigned IPA is not installable on a normal iPhone until it is signed with an Apple provisioning profile and certificate.

## API

Enter the endpoint, model and key in **Настройки → Подключение**. The client sends OpenAI-compatible JSON and consumes SSE `data:` chunks. The API key is stored in `UserDefaults` for this development build; use Keychain before production distribution.
