# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.10.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.0/ukar-v1.10.0-mac-apple-silicon.tar.gz"
      sha256 "99bbe5611b4ac74c9dcaf758f674a209dcaef6808b0be0502eafa5348f7e9352"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.0/ukar-v1.10.0-mac-intel.tar.gz"
      sha256 "ac38bf9d06848affaac3ece1aada9c1db85f851da898ae94fb3373d6d3f9219a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.0/ukar-v1.10.0-linux-arm64.tar.gz"
      sha256 "479ddfe5ce014c5236fd5e0f11ffe2f0f488c393981a3bae3f20d01bbe064da3"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.0/ukar-v1.10.0-linux-x86_64.tar.gz"
      sha256 "765121d78937457100f51dd28eac4a3b66eb20bffd5c47ee08a489552469f25d"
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
