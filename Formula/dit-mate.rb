class DitMate < Formula
  include Language::Python::Virtualenv

  desc "A suite of utilities for Digital Imaging Technicians and post-production workflows."
  homepage "https://github.com/lucuma13/dit-mate"
  url "https://github.com/lucuma13/dit-mate/archive/refs/tags/0.2.0.tar.gz"
  sha256 "895025881ff82a7d651fb115f81a0b2d8912a0cf075bf27605b3865a525c88c9"
  license "MIT"

  depends_on "exiftool"
  depends_on "ffmpeg"
  depends_on "media-info"
  depends_on "redcine-x-pro"
  depends_on "python@3.15"

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/d6/96/549558270586699a271a18b1111482dc3fc39baa0ef61d183e230d2c961d/platformdirs-4.14.9.tar.gz"
    sha256 "c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60297bd753684d5d"
  end

  resource "pyperclip" do
    url "https://files.pythonhosted.org/packages/e8/52/d87eba7cb129b81563019d1679026e7a112ef76855d6159d24754dbd2a51/pyperclip-1.11.0.tar.gz"
    sha256 "244035963e4428530d9e3a6101a1ef97209c6825edab1567beac148ccc1db1b6"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basicmeta --version")
    assert_match version.to_s, shell_output("#{bin}/dit-mate --version")
    assert_match version.to_s, shell_output("#{bin}/mkday --version")
    assert_match version.to_s, shell_output("#{bin}/mrl --version")
    assert_match version.to_s, shell_output("#{bin}/xpandroll --version")
  end
end
