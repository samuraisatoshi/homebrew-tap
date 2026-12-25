# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.14.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.0/ukar-v1.14.0-mac-apple-silicon.tar.gz"
      sha256 "782734e5696258369cf0035a27cd25231518d4aedfc5e3a18aee8f57eca9a48c"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.0/ukar-v1.14.0-mac-intel.tar.gz"
      sha256 "8fcb845818669fffc6a1383acc68364473227b267981235e85c633d485871956"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.0/ukar-v1.14.0-linux-arm64.tar.gz"
      sha256 "4c50a7858b031c90e18bda5c835ef5ba51c10f1771c3ccbb3047c5fe63ca5859"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.0/ukar-v1.14.0-linux-x86_64.tar.gz"
      sha256 "5f67b4fde2c1e2c83839ce883eb9a72119b595c3b329f237a1277207c0abcb45"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE") && File.exist?("NOTICE")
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
