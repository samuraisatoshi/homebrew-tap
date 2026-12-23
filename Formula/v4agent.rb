class V4agent < Formula
  desc "Streaming biological compression (v4stream) and two-stage MCP/ACP genome gateway (v4agent)"
  homepage "https://github.com/samuraisatoshi/v4agent"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/v4agent/releases/download/v0.2.1/v4agent-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "51e9304e3aa5fe15942fb142b10528ad0c7733f5b69cf524e099fdb4e23d2119"
    else
      url "https://github.com/samuraisatoshi/v4agent/releases/download/v0.2.1/v4agent-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "8eb92b95a08b5ed5f98668489d34d6c5bb4bcb6b1c8d146c9365f8ad288ea6ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/v4agent/releases/download/v0.2.1/v4agent-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f077ef8f30f2aa9a262c4ca2c5ff608f6bc7ce5ad3fe628dac7514742f6e715"
    else
      url "https://github.com/samuraisatoshi/v4agent/releases/download/v0.2.1/v4agent-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ca4549bed16a02564ab68b7b1466e50b4d39a6db7798d871d9ccdf08db2a42d"
    end
  end

  def install
    bin.install "v4agent", "v4stream"
    include.install "include/v4stream.h" if File.exist?("include/v4stream.h")
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE")
  end

  def caveats
    <<~EOS
      Run the interactive setup wizard to configure local AI workbenches:
        v4agent setup

      Verify installation and MCP handshake health:
        v4agent doctor
    EOS
  end

  test do
    assert_match "v4agent 0.2.1", shell_output("#{bin}/v4agent --version")
    assert_match '"ok": true', shell_output("#{bin}/v4agent doctor --json")
  end
end
