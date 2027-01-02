# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.24.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.2/ukar-v1.24.2-mac-apple-silicon.tar.gz"
      sha256 "7d79e9d92ecdc2de3d7d161625ccee9e624ded11306a6d246c1a787d286ff74b"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.2/ukar-v1.24.2-mac-intel.tar.gz"
      sha256 "e3d50d4f7a00dbfbe88c48edd789545eaacec48c2f04a05e955c45e35464244c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.2/ukar-v1.24.2-linux-arm64.tar.gz"
      sha256 "323dd4bdb1abafd0293bbffbf54f9ec85dc96d3f176d3cf5299cb3e7c7812c69"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.2/ukar-v1.24.2-linux-x86_64.tar.gz"
      sha256 "397bc58f0d28460e0a187a3e4540ef1e54bb08ac56dcfd91a0206fd487f1276d"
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
