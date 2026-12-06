class TlcRsAddons < Formula
  desc "Optional multi-host AI agent plugins and Mermaid statechart tools for tlc-rs"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.1.0/tlc-rs-addons-v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "f67e6470c591b300f2b0977176f5f73a0d18f792005dcc4d2dc81d2b34c6aa0b"
  license "MIT"

  depends_on "samuraisatoshi/tap/tlc-rs"
  depends_on "python@3"

  def install
    pkgshare.install "plugins", "skill", "mcp-proxy"
    bin.install "bin/tlc-rs-plugin"
    bin.install "bin/tlc-rs-mermaid"
  end

  def caveats
    <<~EOS
      Install or remove host plugins for your chosen AI harnesses:
        tlc-rs-plugin install antigravity
        tlc-rs-plugin install claude opencode codex grok hermes cursor
        tlc-rs-plugin install all
        tlc-rs-plugin status
    EOS
  end

  test do
    output = shell_output("#{bin}/tlc-rs-plugin list")
    assert_match "antigravity", output
    assert_match "grok", output
  end
end
