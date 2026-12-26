# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.16.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.1/ukar-v1.16.1-mac-apple-silicon.tar.gz"
      sha256 "b545146579629b8659267baca7eb1b1c8a6de9119f49ae24dd37fb322c749713"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.1/ukar-v1.16.1-mac-intel.tar.gz"
      sha256 "e1107894aed6ca268689de2a2901b0fc0974784291f518f88806642acc4fe80d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.1/ukar-v1.16.1-linux-arm64.tar.gz"
      sha256 "46c5f60d313d5f88c0b2eb1d027f8553c3f763f86fa4da782863ac76c26b798a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.1/ukar-v1.16.1-linux-x86_64.tar.gz"
      sha256 "804e2cdea17287c65752cc905bf9a74abd1b778c9b158fca6037a1e9697e94e0"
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
