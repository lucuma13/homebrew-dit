cask "prem-down" do
  version "0.2.0"

  on_macos do
    on_intel do
      sha256 "5c7a94f672e51eeff0b3399bd6a56574069f889c388eb6ebc92e5435966c309c"
      url "https://github.com/lucuma13/prem-down/releases/download/v#{version}/prem-down_binary_macos_amd64.tar.gz"
    end
    on_arm do
      sha256 "3091d4e5cda516f79d45f0b6258add9a47e8c6166eb8fd593d5e099d18518389"
      url "https://github.com/lucuma13/prem-down/releases/download/v#{version}/prem-down_binary_macos_arm64.tar.gz"
    end
  end

  name "prem-down"
  desc "Downgrade Premiere Pro project files so older versions can open them"
  homepage "https://github.com/lucuma13/prem-down"

  livecheck do
    skip "Auto-generated on release."
  end

  installer script: {
    executable: "prem-down",
    args:       ["integrate", "on"],
  }
  binary "prem-down"

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/prem-down"]
    end
  end

  uninstall script: {
    executable:   "prem-down",
    args:         ["integrate", "off"],
    must_succeed: false,
  }

  # No zap stanza required

end
