# Misakago Homebrew Tap

[English](https://github.com/Misakago/dji-vibe-mic#readme) · [简体中文](https://github.com/Misakago/dji-vibe-mic/blob/main/README.zh-Hans.md) · [繁體中文](https://github.com/Misakago/dji-vibe-mic/blob/main/README.zh-Hant.md) · [日本語](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ja.md) · [한국어](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ko.md)

[**dji-vibe-mic**](https://github.com/Misakago/dji-vibe-mic) maps the pairing button on a DJI Mic to dictation, send and undo on macOS. This is an independent project with no affiliation with or endorsement by DJI, OpenAI or Apple.

**Device coverage** · The original Mic Mini is the reference device. Mini 2 Bluetooth is experimental. Version 2.0 lets you preview all six transmitters and try the same protocol on Mini 2S, Mic 2, Mic 3 and the original DJI Mic. These four still need hardware verification. A recognized audio input alone does not imply button support. For an experimental receiver, press the real pairing button once in **Practice** after connecting. [Report results or contribute a fix](https://github.com/Misakago/dji-vibe-mic/issues/5).

## Install

```sh
brew install --cask misakago/tap/dji-vibe-mic
```

If Homebrew asks to trust a cask, check that it names `misakago/tap/dji-vibe-mic` before confirming.

Use an Apple silicon Mac running macOS 26 or later and [Homebrew](https://brew.sh/) in its standard location.

**New Mac?** Apple’s [Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/) are enough. Full Xcode is optional. If the tools are missing, run `xcode-select --install`, finish the Apple installer, then run the Homebrew command. If your tools are too old, update them in **System Settings → General → Software Update**. The build needs Swift 6.2+ and the macOS 26 SDK or later.

Homebrew verifies the SHA256 digest of the tagged source. Your Mac builds and signs the menu bar app and its dedicated audio input locally. The app has not been notarized by Apple. Starting with 1.0.3, the installer reuses a dedicated signing identity in your login keychain. When migrating from an older signature, macOS may ask for Bluetooth or Accessibility access again. macOS asks for administrator approval to write the system audio plug-in. The installer never restarts the audio service.

A fresh Homebrew install opens **Device** automatically. Reopen `dji-vibe-mic` from Applications or Spotlight. If the input shows **Not loaded** or **Reload pending**, stop all playback and recording, then use **Restart Audio…**. This requires approval and briefly interrupts audio in all apps. You can also restart your Mac later.

To [set up Codex](https://github.com/Misakago/dji-vibe-mic#codex), click **Device → Set Up Codex ↗**. Follow the illustrated guide and choose **Voice** in the ChatGPT Settings sidebar. Setup needs no Accessibility access. Select **dji-vibe-mic (Virtual)** under **Microphone** and set **Global dictation → Single-tap shortcut** to **⌃⌥D**. Keep your usual macOS input.

**Bluetooth sound protection** is on by default. Even a short alert played through DJI can interrupt button reports. When macOS switches to DJI on connection, the app tries to restore your previous sound and alert outputs separately. If DJI was already selected at launch or your headphones are gone, check **Device → Sound Settings…** and choose a safe output. The app never guesses a speaker. To use another audio manager, turn off **Device → Diagnostics… → Protect Sound Output**.

**Accessibility is required to send shortcuts.** Click **Device → Accessibility → Open Settings…** and enable the app. If missing, add it from Applications with **+**. The optional **Shortcuts → Dictation Only** mode skips the menu and calibration. Press once to start and once to stop.

On Bluetooth, **Device** shows the transmitter battery level when macOS reports a unique match. After connecting, choose **Device → Global dictation → Test Dictation**. The app checks the dictation bar, virtual input and audio level. **Device → Diagnostics…** shows keystroke access. Driver 2.1.3 keeps the original UID. Restart your Mac when convenient if the app reports a pending reload.

The menu bar microphone badge means DJI audio is ready, even between dictations. A slash means listening is paused or audio is unavailable. Audio processing starts only when an app reads the virtual microphone.

By default, press once to open the selector. Wait for Dictate, Send or Undo to light up, then press again. While Codex is dictating through dji-vibe-mic, press once to stop without opening the selector. Change the order in **Shortcuts → Beat order**. Upgrades keep your existing order. A rapid double press can switch the transmitter to receiver mode and disconnect Bluetooth.

**Before using the Bluetooth menu**, return to the app and complete the calibration in **Practice**. The app matches the timing to your transmitter and beat length, then uses it for both practice and everyday shortcuts. USB works independently.

Calibration has been tried with one first-generation transmitter. Other firmware versions, receiver behavior and long-term reliability still need testing. See [first use](https://github.com/Misakago/dji-vibe-mic#setup), [Mac test results](https://github.com/Misakago/dji-vibe-mic/blob/main/Docs/Verification.md) and the [hardware checklist](https://github.com/Misakago/dji-vibe-mic/blob/main/Docs/Hardware.md).

## Update or uninstall

From 1.0.4, the app checks daily and shows a summary once per new release when idle. Choose **Update** to install or **Later** to keep working. You can always check manually in **Device → Software Update** or run the following command.

```sh
brew upgrade --cask dji-vibe-mic
```

End dictation before uninstalling the app and its audio input.

```sh
brew uninstall --cask dji-vibe-mic
```

Preferences are kept by default. Add `--zap` to remove them. After uninstalling the last cask from this tap, you can remove the tap with `brew untap misakago/tap`.

## Maintenance

Require **Verified** on GitHub for new commits in both repositories. Check that the [commit API](https://docs.github.com/en/rest/commits/commits#get-a-commit) reports `verified: true` and `reason: valid` before tagging. Keep published tags unchanged.

The [release script](https://github.com/Misakago/dji-vibe-mic/blob/main/Scripts/release.sh) generates the cask from the tagged source archive. Both repositories use the same version tag. The tap checks the archive digest, embedded version and cask on Linux. App and audio driver tests run locally on macOS.

The cask and original project code are available under the [MIT license](LICENSE).
