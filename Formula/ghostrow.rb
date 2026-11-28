class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.2.0/ghostrow-1.2.0-macos-arm64.tar.gz"
      sha256 "ea1e4b8e27adcac277a672f61bbd37491cc09f5727c12f0923124f9e51eb961b"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.2.0/ghostrow-1.2.0-macos-x64.tar.gz"
      sha256 "17fccb4e7c483cd230a62bd3c2f2ecd655d2bcc446aff8d9dd8d79ac7ede183e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.2.0/ghostrow-1.2.0-linux-arm64.tar.gz"
      sha256 "2931cfe5fdfb94161374ab5373a245c7547d0a45e46c0fba8eb2249161eb5a35"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.2.0/ghostrow-1.2.0-linux-x64.tar.gz"
      sha256 "a03038a35af6335c0db28e9523f40268556d863d8b73ed7f6dda73d44df9a421"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
