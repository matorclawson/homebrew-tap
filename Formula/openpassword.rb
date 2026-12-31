class Openpassword < Formula
  desc "Command-line client for an OpenPassword server"
  homepage "https://github.com/rodriveracom/openpassword"
  url "https://github.com/rodriveracom/openpassword/releases/download/v0.5.19/openpassword-cli-v0.5.19.cjs"
  sha256 "a02bd99002f8d1b1140e4cded974326cb62e5e300ad950dbfc9007fce4bcec56"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    bin.install "openpassword-cli-v0.5.19.cjs" => "openpassword"
  end

  test do
    assert_match "OpenPassword CLI 0.5.19", shell_output("#{bin}/openpassword version")
  end
end
