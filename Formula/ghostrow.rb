class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.0/ghostrow-1.0.0-macos-arm64.tar.gz"
      sha256 "32cc6c78726587ef2cc16e795160d758b678f5778a114878bc70d4fea7102471"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.0/ghostrow-1.0.0-macos-x64.tar.gz"
      sha256 "6b9c92373c2bea93576e6403259cef44f96a4a26dc6335ef915abc1768d38a72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.0/ghostrow-1.0.0-linux-arm64.tar.gz"
      sha256 "8e1c536455949ec1c6aadc48c9797ae2c702a3328e01c5e15b47535301608656"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.0/ghostrow-1.0.0-linux-x64.tar.gz"
      sha256 "042848fabd13e07205ea9d99b2a23c0e0966c2ceb27f50ce45c0d47fb63f144d"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
