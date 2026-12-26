# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.17.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.17.0/ukar-v1.17.0-mac-apple-silicon.tar.gz"
      sha256 "ce94d4d0e538570891df0f22461f5099454a7738955721bbb3b21eb4ced99874"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.17.0/ukar-v1.17.0-mac-intel.tar.gz"
      sha256 "9a16c8c98daa8e4aee284157c3a928806d81d478d265371c048de489a007f12a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.17.0/ukar-v1.17.0-linux-arm64.tar.gz"
      sha256 "9fe3d2289178bcac82e3640d9f547dee786a2b9d62721ed7b6025eae5381d264"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.17.0/ukar-v1.17.0-linux-x86_64.tar.gz"
      sha256 "cbac24e97b4cc1b215824ad87397969c7f4c1334feffdf95aede24584d9c443e"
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
