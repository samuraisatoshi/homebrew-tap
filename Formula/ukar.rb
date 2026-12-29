# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.22.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.0/ukar-v1.22.0-mac-apple-silicon.tar.gz"
      sha256 "9c6f0fad1c348cb93b7151f2547fb84343e96af42632ac15430a0d3efba60792"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.0/ukar-v1.22.0-mac-intel.tar.gz"
      sha256 "63598b39824a63299a9c9614547fb0e4e6e74aea12e2b6e14735f032751bde72"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.0/ukar-v1.22.0-linux-arm64.tar.gz"
      sha256 "d4fa5d81fe08c3d54f78eaaef5c1dfe1ec92f24ae4e3d8064f73746501b56b8d"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.22.0/ukar-v1.22.0-linux-x86_64.tar.gz"
      sha256 "8c26831d10f0b223ec16e114a8124d7088f4b6e994c532bc4213e6ee600afeb6"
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
