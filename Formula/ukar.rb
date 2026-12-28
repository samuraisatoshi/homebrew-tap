# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.19.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.19.3/ukar-v1.19.3-mac-apple-silicon.tar.gz"
      sha256 "dfa8e7dd2d70bb4a1a400e499d2ab6a4ec456aacb05f0ef35ac8bd2f29a3cefe"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.19.3/ukar-v1.19.3-mac-intel.tar.gz"
      sha256 "76920b6590203f4c605f1e622eb9c09e570de693a42919fa3cfa5cb9176ec1b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.19.3/ukar-v1.19.3-linux-arm64.tar.gz"
      sha256 "d637711ff2b7aa8711be180e91f90c181819132d1a4e13663535830e17cee30a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.19.3/ukar-v1.19.3-linux-x86_64.tar.gz"
      sha256 "0b0a377611504e5d81b71bae4ea1b6080a79715d6bb94404960214c04a392edb"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install"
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
