class Dostoevsky < Formula
  desc "Embedded storage engine with memory and workflow command-line tools"
  homepage "https://github.com/rodriveracom/dostoevsky"
  url "https://github.com/rodriveracom/dostoevsky/archive/refs/tags/v0.6.0-alpha.1.tar.gz"
  sha256 "24bd49bfae2b087456edfecc181692f9cf8feb24f6915eb0f1fc5a8a54b9f379"
  license "MIT"

  depends_on "rust" => :build

  # The commit the tag points to, shown by --version.
  COMMIT = "1ce4477ef511dac2a6e533b1bb40dae4e29c9c1c".freeze

  def install
    ENV["DOST_RELEASE_BUILD"] = "1"
    ENV["DOST_RELEASE_COMMIT"] = COMMIT
    system "cargo", "install", *std_cargo_args(path: "rust/crates/dostoevsky-cli")
  end

  test do
    assert_match "v0.6.0 (#{COMMIT}", shell_output("#{bin}/dostoevsky --version")
  end
end
