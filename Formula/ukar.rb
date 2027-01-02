# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.26.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.26.1/ukar-v1.26.1-mac-apple-silicon.tar.gz"
      sha256 "2b3666ba75218a48721c009832aeddf91ae82c141169d110b4103bafefce386d"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.26.1/ukar-v1.26.1-mac-intel.tar.gz"
      sha256 "5fd1e7866325e038d79d9e7c49b3fff171a4558ab498fcb7cd35853ccd6c6aec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.26.1/ukar-v1.26.1-linux-arm64.tar.gz"
      sha256 "558e073c87593c5d029facd0e5ed3c8b92b90c3bd78cc487b59fa43a7312e7fa"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.26.1/ukar-v1.26.1-linux-x86_64.tar.gz"
      sha256 "8321ebb3d057d03b4ddf0e0636b36afecc48f0ba614282321936ca930494460a"
    end
  end

  def install
    %w[
      bin mcp config scripts docs harness .opencode .ukar
      INSTALL.md INSTALL_LLM.md SETUP-GUIDE.md README.md
    ].each do |entry|
      libexec.install entry if File.exist?(entry)
    end
    bin.install_symlink libexec/"bin/ukar-core",
                        libexec/"bin/ukar-migrate",
                        libexec/"bin/ukar-install",
                        libexec/"bin/ukar-cli"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE") && File.exist?("NOTICE")
    prefix.install "COMMERCIAL-LICENSE.md" if File.exist?("COMMERCIAL-LICENSE.md")
    pkgshare.install_symlink libexec/"harness" if Dir.exist?(libexec/"harness")
  end

  def caveats
    <<~EOS
      Complete setup (copies the self-contained bundle to ~/.ukar/install and configures DB, AI, MCP, hooks, and service):
        ukar-install

      Unattended setup:
        ukar-install --yes --cli all

      Register all 6 AI harnesses over Streamable HTTP (no git clone needed):
        node ~/.ukar/install/scripts/register-all.js --harness all --transport http

      Inspect AI providers and check core version:
        ukar-cli ai providers
        ukar-core --version

      Autonomous LLM install guide:
        #{libexec}/INSTALL_LLM.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ukar-core --version")
  end
end
