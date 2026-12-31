class TlcRsJit < Formula
  desc "Transitional alias for unified tlc-rs (Cranelift JIT and Metal are built in)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.1/tlc-rs-addons-v0.10.1.tar.gz"
  version "0.10.1"
  sha256 "6f827320eb4c4332950d95d34de1acb99e90a832f40d6fe1a024a98a9428e704"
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
