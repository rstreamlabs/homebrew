class Rstream < Formula
  desc "Secure outbound-only tunnels for private service connectivity"
  homepage "https://rstream.io"
  version "1.40.0"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmxmjilqg000p08l2ipshgpj2/download"
      sha256 "32531fc493935d120baaabccaef0ec80d6cdb275634e5ceee4979fe5be607e50"
    else
      url "https://rstream.io/api/packages/cmxmjiikh000o08l2vvomvo0f/download"
      sha256 "fdc4645d97821cd731af3a2c53634f33c22571ad3474121fafc337725529c616"
    end
  end
  on_linux do
    if Hardware::CPU.intel?
      url "https://rstream.io/api/packages/cmxmjhzhn000i08l2lbeztuzo/download"
      sha256 "24899b7864e6793e7fd53e4e32fa7c422624ec390cf6027a750610081d4edc27"
    else
      url "https://rstream.io/api/packages/cmxmjgy1i000408l2yy5mvp31/download"
      sha256 "93304f2016e40a4c6afb6792af25ab38814a764d881d2601df08ecbbf3c0384a"
    end
  end
  def install
    bin.install "rstream"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rstream --version")
  end
end
