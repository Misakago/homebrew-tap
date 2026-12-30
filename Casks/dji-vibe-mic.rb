cask "dji-vibe-mic" do
  version "1.0.7"
  sha256 "59e3537a238da076f0c6d9e368dc0817d47d1f1c95b090d6b860936b1fcc3c5e"

  url "https://github.com/Misakago/dji-vibe-mic/archive/refs/tags/v#{version}.tar.gz"
  name "dji-vibe-mic"
  desc "DJI Mic Mini and Mini 2 pairing button for dictation, undo and send"
  homepage "https://github.com/Misakago/dji-vibe-mic"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  preflight_steps do
    if_path_exists "dji-vibe-mic-{{version}}" do
      run "/bin/bash",
          args: ["{{staged_path}}/dji-vibe-mic-{{version}}/Scripts/build.sh", "homebrew", "{{version}}"]
      move "dji-vibe-mic-{{version}}/build/Delivery.noindex", "Delivery.noindex"
      remove "dji-vibe-mic-{{version}}", recursive: true
    end
  end

  installer script: {
    executable: "Delivery.noindex/Deploy",
    args:       ["install", "/Applications", version.to_s, "--open-on-first-install"],
    sudo:       false,
  }

  uninstall script: {
    executable: "Delivery.noindex/Deploy",
    args:       ["uninstall", "/Applications"],
    sudo:       false,
  }

  zap trash: [
    "~/Library/Caches/local.dji-vibe-mic",
    "~/Library/Preferences/local.dji-vibe-mic.plist",
    "~/Library/Saved Application State/local.dji-vibe-mic.savedState",
  ]

  caveats <<~EOS
    The installer keeps a local signing identity in your login keychain for future updates.
    When upgrading from an older signature, macOS may ask for permissions once more.
    In Device, click Set Up Codex for a visual guide.
    Bluetooth protection restores previous sound and alert outputs when available.
    If Device reports a conflict, choose a safe output in Sound Settings.
    In Voice, select dji-vibe-mic (Virtual) and set the single-tap shortcut to Control-Option-D.
    Allow Accessibility in Device to send shortcuts. Use Test Dictation to check the virtual input.
    Press once to open the menu.
    Press again when the action lights up. Avoid rapid double presses.
    For Bluetooth menu control, calibrate in Practice. Dictation Only skips the menu.
    If Virtual Mic shows "Not loaded" or "Reload pending", use Restart Audio or restart your Mac.
  EOS
end
