# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.24.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.1/ukar-v1.24.1-mac-apple-silicon.tar.gz"
      sha256 "5ba6bc17b3dfb74da1548cb52b1cab51c8659d0660bb0fdcb3d3cdca684d309a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.1/ukar-v1.24.1-mac-intel.tar.gz"
      sha256 "73c71e7fdf019726c650be5f853503a7d15b98ccc9bb35e80c2b90224070f574"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.1/ukar-v1.24.1-linux-arm64.tar.gz"
      sha256 "dc0ebab410f4e97d9e4a5b23a589b1193b031694d83203d5aa0a7045039dad9d"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.24.1/ukar-v1.24.1-linux-x86_64.tar.gz"
      sha256 "999d73c9cf871a1f70dd5db85a2d33f03c5eb5d6c143431a320c174c56d2b7be"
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
