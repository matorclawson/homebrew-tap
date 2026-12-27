class Openpassword < Formula
  desc "Command-line client for an OpenPassword server"
  homepage "https://github.com/rodriveracom/openpassword"
  url "https://github.com/rodriveracom/openpassword/releases/download/v0.5.16/openpassword-cli-v0.5.16.cjs"
  sha256 "e67582b980696478643dfd54cb99d93b07a096383ed93078a4897e50b91f9a73"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    bin.install "openpassword-cli-v0.5.16.cjs" => "openpassword"
  end

  test do
    assert_match "OpenPassword CLI 0.5.16", shell_output("#{bin}/openpassword version")
  end
end
