class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.0.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.2/ghostrow-1.0.2-macos-arm64.tar.gz"
      sha256 "b460a2b71c0c9438116fbbd2f52123f4a54cc5a37838b26b5d1bcbef041cf43d"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.2/ghostrow-1.0.2-macos-x64.tar.gz"
      sha256 "22b7621fc1bb6593dd06c1e94fc2a3937f623a3ad83149d1e24758364b4d112c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.2/ghostrow-1.0.2-linux-arm64.tar.gz"
      sha256 "2c1e800f2c7a13ca43e4149d6a3be34e3e168c59b76dd92bd3d6b2f9effa1942"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.2/ghostrow-1.0.2-linux-x64.tar.gz"
      sha256 "61b9886c0667ef99ca5c136d05ddad04d324f9852b57e0c7597ec066dbfa343d"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
