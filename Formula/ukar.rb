# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.11.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-mac-apple-silicon.tar.gz"
      sha256 "cf382446ed7eff83b745764ec88c93be2972189c2cfbed62a3e564d9ec8196e3"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-mac-intel.tar.gz"
      sha256 "39ac21c9cefcf29a231a9bdc02b8507e34836d9faf65c73e685a90f7e7e0e1f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-linux-arm64.tar.gz"
      sha256 "0132c918053f96af86181af0fc46937264a5f0c417a8f387e912b0ae66dc4fa4"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-linux-x86_64.tar.gz"
      sha256 "9c2fbc9194c371d8ea175ed5c4aa6d759cd8cee73f87e49f69417b2616f52f15"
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
