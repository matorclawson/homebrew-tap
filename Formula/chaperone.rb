class Chaperone < Formula
  desc "Fail-closed policy gate and receipt log for MCP servers and agent tools"
  homepage "https://github.com/rodriveracom/chaperone"
  url "https://github.com/rodriveracom/chaperone/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "4c6952a84842991d617f8ed384f63f3ff21cf988685faeb57fce8ac47c7a6179"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/chaperone-cli")
  end

  test do
    assert_match "chaperone #{version}", shell_output("#{bin}/chaperone --version")
  end
end
