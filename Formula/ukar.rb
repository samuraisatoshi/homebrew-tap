# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.25.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.25.0/ukar-v1.25.0-mac-apple-silicon.tar.gz"
      sha256 "c1bcb0a37736c9f4dc8bff06e75d1999bd97167ff17cc06da0238ee6dab1cd9a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.25.0/ukar-v1.25.0-mac-intel.tar.gz"
      sha256 "927e34aedd49d0ece7c48f250458d37e6e22d3ebddcf2d78bcb820a20af60ce0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.25.0/ukar-v1.25.0-linux-arm64.tar.gz"
      sha256 "819f9bc34e0ac58bc61874f632d704aa90e011a3a99f8954a14a568cca5b1ffd"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.25.0/ukar-v1.25.0-linux-x86_64.tar.gz"
      sha256 "90e6bff9bcfd3298880ac01c6b6cf3fcbdca3c5a3482416a3e9991574505863f"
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
