# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.22.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.1/ukar-v1.22.1-mac-apple-silicon.tar.gz"
      sha256 "8411d89cabf0f156f1361ca54d18f8dea4d9d43ae42c7dce1e320b7c9f32fe3d"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.1/ukar-v1.22.1-mac-intel.tar.gz"
      sha256 "693cadeea16dbfc81ea7bbbf614665888bdc8ee9308f5ab57edf31011e86bb89"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.1/ukar-v1.22.1-linux-arm64.tar.gz"
      sha256 "3e0d52b18ab41edef32e4c0fa06b8a14e9e23a76336f147fcaf650f3cc07dad5"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.1/ukar-v1.22.1-linux-x86_64.tar.gz"
      sha256 "518477be5fcefe25c1ffed76cfa6584dfab7d18bce99355f1d66eedecd625e05"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install", "bin/ukar-cli"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE") && File.exist?("NOTICE")
    prefix.install "COMMERCIAL-LICENSE.md" if File.exist?("COMMERCIAL-LICENSE.md")
    pkgshare.install "harness" if Dir.exist?("harness")
  end

  def caveats
    <<~EOS
      Run the installer to configure PostgreSQL, Ollama, and MCP clients:
        ukar-install

      Check the installed core version:
        ukar-core --version

      Compiled harness reference trees are installed under:
        #{pkgshare}/harness
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ukar-core --version")
  end
end
