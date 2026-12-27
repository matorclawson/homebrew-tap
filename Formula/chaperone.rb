class Chaperone < Formula
  desc "Fail-closed policy gate and receipt log for MCP servers and agent tools"
  homepage "https://github.com/rodriveracom/chaperone"
  url "https://github.com/rodriveracom/chaperone/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "57fe37eb55b405e51ab8e984c72e0b1c7088a6e35821f271fab8383cec7430d8"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/chaperone-cli")
  end

  test do
    assert_match "chaperone #{version}", shell_output("#{bin}/chaperone --version")
  end
end
