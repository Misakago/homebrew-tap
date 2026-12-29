# Misakago Homebrew Tap

[English](https://github.com/Misakago/dji-vibe-mic#readme) · [简体中文](https://github.com/Misakago/dji-vibe-mic/blob/main/README.zh-Hans.md) · [日本語](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ja.md) · [한국어](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ko.md)

[**dji-vibe-mic**](https://github.com/Misakago/dji-vibe-mic) maps the pairing button on a first-generation DJI Mic Mini to dictation, send and undo on macOS. This is an independent project with no affiliation with or endorsement by DJI, OpenAI or Apple.

## Install

```sh
brew install --cask misakago/tap/dji-vibe-mic
```

Use an Apple silicon Mac running macOS 26 or later, a current Homebrew installation in its standard location, and Xcode or Command Line Tools with Swift 6.2 or later.

Homebrew verifies the SHA256 digest of the tagged source. Your Mac builds and signs the menu bar app and its dedicated audio input locally. The build is ad hoc signed and has not been notarized by Apple. macOS asks for administrator approval to write the system audio plug-in. The installer never restarts the audio service.

Open `dji-vibe-mic` in Applications or Spotlight. If the input shows **Not loaded**, restart your Mac when convenient.

To [set up Codex](https://github.com/Misakago/dji-vibe-mic#codex), open **Settings → Voice** in the ChatGPT desktop app. Select **听写麦克风 (Virtual)** under **Microphone** and set **Global dictation → Single-tap shortcut** to **⌃⌥D**. Leave the macOS audio defaults unchanged.

**The physical transmitter and receiver still need testing.** See [first use](https://github.com/Misakago/dji-vibe-mic#setup), [Mac test results](https://github.com/Misakago/dji-vibe-mic/blob/main/Docs/Verification.md) and the [hardware checklist](https://github.com/Misakago/dji-vibe-mic/blob/main/Docs/Hardware.md).

## Update or uninstall

Use **Device → Software Update** in the app or run the following command.

```sh
brew upgrade --cask dji-vibe-mic
```

End dictation before uninstalling the app and its audio input.

```sh
brew uninstall --cask dji-vibe-mic
```

Preferences are kept by default. Add `--zap` to remove them. After uninstalling the last cask from this tap, you can remove the tap with `brew untap misakago/tap`.

## Maintenance

The [release script](https://github.com/Misakago/dji-vibe-mic/blob/main/Scripts/release.sh) generates the cask from the tagged source archive. Both repositories use the same version tag. The tap checks the archive digest, embedded version and cask on Linux. App and audio driver tests run locally on macOS.

The cask and original project code are available under the [MIT license](LICENSE).
