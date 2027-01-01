# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.24.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.0/ukar-v1.24.0-mac-apple-silicon.tar.gz"
      sha256 "9ca6f8de56e6572c5989bcec07ec0ed3c51ac9478a8340b44e9460616866ab89"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.0/ukar-v1.24.0-mac-intel.tar.gz"
      sha256 "2f55b252d6290d18bcaf6185c63a55a3d996113df8c320b837e76b04f3a31668"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.0/ukar-v1.24.0-linux-arm64.tar.gz"
      sha256 "4f73686f7e023d2824e6cf002a3154cb1e474a8b2477c154520d79a38c75ab81"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.0/ukar-v1.24.0-linux-x86_64.tar.gz"
      sha256 "67cff2e71c5e0e77fef493ad593c7a1c84188aad9c45641a0c4af290bb10ffa9"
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
