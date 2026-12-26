class TlcRsAddons < Formula
  desc "Optional multi-host AI agent plugins and Mermaid statechart tools for tlc-rs"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-addons-v0.8.1.tar.gz"
  version "0.8.1"
  sha256 "ff23a9bb9dd012451d8c8433cf03a6bfbe9735feb95deb2c3be1148b83144f7d"
  license "MIT"

  depends_on "samuraisatoshi/tap/tlc-rs"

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
