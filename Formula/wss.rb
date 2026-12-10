class Wss < Formula
  desc "Rust CLI to download files from wenshushu.cn via pickup code or share link"
  homepage "https://github.com/QuarkPixel/wss"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.0/wss-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "715abc88f8d37ecd30986bda9ce5b750419233362d4fa250503777f22d9956cf"
    else
      url "https://github.com/QuarkPixel/wss/releases/download/v0.1.0/wss-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1c6f3338e9ffff1c38d45b26e3d6a26085780885b37dd305d7ef4cb1ff30d92b"
    end
  end

  on_linux do
    url "https://github.com/QuarkPixel/wss/releases/download/v0.1.0/wss-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4122daf9db08c5911ad9923589a3074b079db2ea675e462e8e39ccf2cbaacc63"
  end

  def install
    bin.install "wss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wss --version")
  end
end
