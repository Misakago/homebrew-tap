cask "dji-vibe-mic" do
  version "0.4.2"
  sha256 "cd2ebba677cf28be65b4b8760312117b743966cc795d2d957c09d5e8be51d364"

  url "https://github.com/Misakago/dji-vibe-mic/archive/refs/tags/v#{version}.tar.gz"
  name "dji-vibe-mic"
  desc "DJI Mic Mini pairing button for dictation, undo and send"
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
    In Device, click Set Up Codex for a visual guide. Leave system audio defaults unchanged.
    In Voice, select dji-vibe-mic (Virtual) and set the single-tap shortcut to Control-Option-D.
    Use Test Dictation to check the shortcut and virtual input. Diagnostics shows keystroke access.
    Press once to wake, then again when the action lights up. Avoid rapid double presses.
    For Bluetooth shortcuts, complete calibration in Practice and save the timing.
    If Virtual Mic shows "Not loaded" or "Reload pending", use Restart Audio or restart your Mac.
  EOS
end
