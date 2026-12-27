class Axe < Formula
  desc "CLI tool for interacting with iOS Simulators via accessibility and HID APIs"
  homepage "https://github.com/cameroncooke/AXe"
  url "https://github.com/cameroncooke/AXe/releases/download/v2.4.1/AXe-macOS-homebrew-v2.4.1.tar.gz"
  sha256 "f3cec3ea61330d728c4276e60fcaa1bc52e80457addb8a44755c543e9187b1ef"
  license "GPL-3.0-only"

  depends_on macos: :sonoma

  def install
    libexec.install "axe", "Frameworks", "AXe_AXe.bundle", "AXeVPN"
    bin.write_exec_script libexec/"axe"
  end

  # The archive ships unsigned; sign the frameworks and the Wireless Bridge's programs, then the
  # executable that loads and runs them.
  post_install_steps do
    run "/usr/bin/codesign", args: [
      "--force", "--sign", "-", "--timestamp=none",
      "{{libexec}}/Frameworks/FBControlCore.framework",
      "{{libexec}}/Frameworks/FBSimulatorControl.framework",
      "{{libexec}}/AXeVPN/axe-vpn-host",
      "{{libexec}}/AXeVPN/axe-vpn-stack",
      "{{libexec}}/AXeVPN/axe-pair-listen",
      "{{libexec}}/axe"
    ]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axe --version")
  end
end
