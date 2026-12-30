class Openpassword < Formula
  desc "Command-line client for an OpenPassword server"
  homepage "https://github.com/rodriveracom/openpassword"
  url "https://github.com/rodriveracom/openpassword/releases/download/v0.5.17/openpassword-cli-v0.5.17.cjs"
  sha256 "4295791e0ca3ce3246cce8af7e48824c34fb3216a8ada6f68f4e5c44864d2306"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    bin.install "openpassword-cli-v0.5.17.cjs" => "openpassword"
  end

  test do
    assert_match "OpenPassword CLI 0.5.17", shell_output("#{bin}/openpassword version")
  end
end
