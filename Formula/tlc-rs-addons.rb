class TlcRsAddons < Formula
  desc "Optional multi-host AI agent plugins and Mermaid statechart tools for tlc-rs"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.11.0/tlc-rs-addons-v0.11.0.tar.gz"
  version "0.11.0"
  sha256 "05f7f99f36292a421203cb0d4126a85b0e54b12020954ee755c5a05476468768"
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
