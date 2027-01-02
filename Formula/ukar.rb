# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.24.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.3/ukar-v1.24.3-mac-apple-silicon.tar.gz"
      sha256 "a91e388cc27cf0b314fe49346098c1572567c055f161c6812fdbed6d2f2db4fb"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.3/ukar-v1.24.3-mac-intel.tar.gz"
      sha256 "f919a1f67b9995abea1bbe4e0792e01fd66fba1227a3e0bd81f5b6a39c8625ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.3/ukar-v1.24.3-linux-arm64.tar.gz"
      sha256 "1a7fab9f31146fa7eb1e95a5e91eae8ebbba682fe3d3d9246677eaca54f9b405"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.3/ukar-v1.24.3-linux-x86_64.tar.gz"
      sha256 "174f0a867a774ca4afdbff9cd7f1b20dfa0ea394e1ded41fb5ff3211ebc1daf7"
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
