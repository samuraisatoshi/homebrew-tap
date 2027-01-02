# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.27.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.27.0/ukar-v1.27.0-mac-apple-silicon.tar.gz"
      sha256 "21bed4812c967dc8ba88a0bb120980463a678df46bf421c653877c4f9c70a2f4"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.27.0/ukar-v1.27.0-mac-intel.tar.gz"
      sha256 "cddef1ef41c09a330a66d3550464dc2bf4176116f20dc2e40e5e13a7289e7404"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.27.0/ukar-v1.27.0-linux-arm64.tar.gz"
      sha256 "3ca00a50a35248209f5f17fb17a2d1724064be2d8c39212e23d9f729a8b1d1fa"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.27.0/ukar-v1.27.0-linux-x86_64.tar.gz"
      sha256 "81b79097a41b4993637c847ad11a708a0e3020f101e57dc3b101dd6df723d9dd"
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
