class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.1.0/ghostrow-1.1.0-macos-arm64.tar.gz"
      sha256 "8d09502bc513db1804b26586364fd02f836c2d919bddd99d673a5621cff5c984"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.1.0/ghostrow-1.1.0-macos-x64.tar.gz"
      sha256 "263b9ff9fdfc5f3515bd20912b51c7efa9c9bb910fbaff64f96a2f63fd47c8fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.1.0/ghostrow-1.1.0-linux-arm64.tar.gz"
      sha256 "18ade58b4126195e23623cd0b849d2b162a92fcae30807060c91b5724d5b8cc4"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.1.0/ghostrow-1.1.0-linux-x64.tar.gz"
      sha256 "5766be0de45cdc42d805c81be774614f9c23464ebad219054345b0ae6433220e"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
