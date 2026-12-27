class Openpassword < Formula
  desc "Command-line client for an OpenPassword server"
  homepage "https://github.com/rodriveracom/openpassword"
  url "https://github.com/rodriveracom/openpassword/releases/download/v0.5.15/openpassword-cli-v0.5.15.cjs"
  sha256 "a42300347b8dd224b8406d2e4abe1a2b2aa6ac21dee8213c56696643005728d5"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    bin.install "openpassword-cli-v0.5.15.cjs" => "openpassword"
  end

  test do
    assert_match "OpenPassword CLI 0.5.15", shell_output("#{bin}/openpassword version")
  end
end
