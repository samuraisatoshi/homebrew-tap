class TlcRsJit < Formula
  desc "Transitional alias for unified tlc-rs (Cranelift JIT and Metal are built in)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.0/tlc-rs-addons-v0.10.0.tar.gz"
  version "0.10.0"
  sha256 "fe6faee49a5c3cc9a49bcbc8994338374aa1709c6a6b8b321a9342154e829ba9"
  license "MIT"

  deprecate! date: "2026-12-28", because: "is now unified into the tlc-rs formula"

  depends_on "samuraisatoshi/tap/tlc-rs"

  def install
    bin.install_symlink Formula["tlc-rs"].opt_bin/"tlc-rs" => "tlc-rs-jit"
  end

  test do
    output = shell_output("#{bin}/tlc-rs-jit --help-llm general")
    assert_match "tlc-rs", output
  end
end
