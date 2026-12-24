# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.11.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.1/ukar-v1.11.1-mac-apple-silicon.tar.gz"
      sha256 "d00ca34abdda0d63344c4c730af3c67b4a485b1030354de7b5bed761e6175001"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.1/ukar-v1.11.1-mac-intel.tar.gz"
      sha256 "a4ed2c37461636688eca7bedfe7e212346ec673c5d092d84ee7d48b6ff43546a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.1/ukar-v1.11.1-linux-arm64.tar.gz"
      sha256 "6a3e725aa87ed9ec8dd14c2bb821b5fb177b2960d6d9d4575401e6c726437f8d"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.1/ukar-v1.11.1-linux-x86_64.tar.gz"
      sha256 "187849e3a22f8f9c59fed961c5f8cf80cab9c2dc7d15fc9b732bad9958d567eb"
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
