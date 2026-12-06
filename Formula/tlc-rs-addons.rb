class TlcRsAddons < Formula
  desc "Optional multi-host AI agent plugins and Mermaid statechart tools for tlc-rs"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-addons-v0.5.0.tar.gz"
  version "0.5.0"
  sha256 "8b82a5d84cd61bc4e4abcb21f14b5adf6c36d2c3fbce99786934080784a6addb"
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
