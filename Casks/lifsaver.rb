cask "lifsaver" do
  version "0.1.0"
  sha256 "0a1b797e7bd4d593df5f83888f256c130f7bf69f53b9e6db6ea8b932f90e8e6f"

  url "https://github.com/lucuma13/lifsaver/releases/download/#{version}/lifsaver-#{version}-macos-universal.zip"
  name "lifsaver"
  desc "Force-mount external camera cards stuck in LIFS Disk Utility limbo"
  homepage "https://github.com/lucuma13/lifsaver"

  depends_on :macos

  app "Lifsaver.app"

  postflight_steps do
    if_path_exists "Lifsaver.app", base: :appdir do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Lifsaver.app"]
    end
  end

  zap trash: "~/Library/Caches/lifsaver"
end
