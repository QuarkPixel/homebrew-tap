class Wss < Formula
  desc "Rust CLI to download files from wenshushu.cn via pickup code or share link"
  homepage "https://github.com/QuarkPixel/wss"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.2/wss-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b1ebf3c8595c8594b9d74a7383ef3c557b4b8993265d734732378ecf6e2b3233"
    else
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.2/wss-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "b5d4c1a887dce6e0aa67a9bc8df9d66b42d3901a46bb4938c910de3f90b00e84"
    end
  end

  on_linux do
    url "https://github.com/QuarkPixel/wss/releases/download/v0.1.2/wss-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ddf8eb53830f6e3d07fb550d18ee4549b26866eafdc99ca0fdffe0e17bb58258"
  end

  def install
    bin.install "wss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wss --version")
  end
end
