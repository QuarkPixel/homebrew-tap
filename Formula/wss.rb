class Wss < Formula
  desc "Rust CLI to download files from wenshushu.cn via pickup code or share link"
  homepage "https://github.com/QuarkPixel/wss"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.1/wss-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "3ca0acdae44cc26873dc4a0c1462f7a6432fbe3a1d00297325ae25ed5bd8dca3"
    else
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.1/wss-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "1366aad7944f7ed993a6fbd8432f1df3166c0a316903acd80a76d79f8f3eb756"
    end
  end

  on_linux do
    url "https://github.com/QuarkPixel/wss/releases/download/v0.1.1/wss-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9b05f50f2bb3d392db72cef690949154cd6012e2c8b0634d7d1d071dbdf48734"
  end

  def install
    bin.install "wss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wss --version")
  end
end
