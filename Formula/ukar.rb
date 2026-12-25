# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.15.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.0/ukar-v1.15.0-mac-apple-silicon.tar.gz"
      sha256 "d3f8104a366e8338d8c23c8e1c6aca34b4c6e06c4f5b20edb7053929689c43cc"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.0/ukar-v1.15.0-mac-intel.tar.gz"
      sha256 "f5e30ca644185627d33546da2b82b7eaf8a546863b94d92db12e94883c30ab16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.0/ukar-v1.15.0-linux-arm64.tar.gz"
      sha256 "1422986940740905c976a0558b73923f8cd04897c4faecd3feefb59eb97219dc"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.0/ukar-v1.15.0-linux-x86_64.tar.gz"
      sha256 "dd2c8600a4746640c0c15ac003cc3b1d765d8dacf3fd8e29ac853f586e476cf6"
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
