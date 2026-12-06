class Rstream < Formula
  desc "Secure outbound-only tunnels for private service connectivity"
  homepage "https://rstream.io"
  version "1.39.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmxc5ywom000u08lhk891nk5u/download"
      sha256 "d7a44b3bfaf07990518a4a21c53de345a9a11244e8b911880109d449fe153eeb"
    else
      url "https://rstream.io/api/packages/cmxc5yr37000t08lh1ct9qp1q/download"
      sha256 "e243caae4945769001b1afc6d951b40f96158db7bf59b624911fca1f75d5baf7"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmxc5xwr0000n08lhzff8y38u/download"
      sha256 "eef907895b7e20e89df94af050d5f7e0012c583230ef59b068dfae36bd43fd33"
    else
      url "https://rstream.io/api/packages/cmxc5w84l000408jsjrr4vkp9/download"
      sha256 "006a941331a026bebb7e779123bbb4e133aafb7aa1a95855b4843b2dab0633da"
    end
  end
  def install
    bin.install "rstream"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rstream --version")
  end
end
