class Rstream < Formula
  desc "Secure outbound-only tunnels for private service connectivity"
  homepage "https://rstream.io"
  version "1.38.2"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmx9dloc2000f08l0gsz8t6jz/download"
      sha256 "54c81c364982d12e136d7166c8f5ab6bceba393237ad40465b509765afca502e"
    else
      url "https://rstream.io/api/packages/cmx9dlius000e08l01wj3h2uo/download"
      sha256 "3bbf18171d690e6f815d25e1fd76f2f01facd3ac1b5624960b0aa4962eb17d7f"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmx9dknio000808l017vxg7g7/download"
      sha256 "a063859c76288939353084155153ffa868b8b5096568f7bb3bad96c3e19de316"
    else
      url "https://rstream.io/api/packages/cmx9dixkx000308jedo16ekn4/download"
      sha256 "36d8605920608ade644ce6734ed8c338f68c624719e76a540d4dc81f7771526a"
    end
  end
  def install
    bin.install "rstream"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rstream --version")
  end
end
