class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.1/ghostrow-1.0.1-macos-arm64.tar.gz"
      sha256 "93930c065b006177b9e1aba3cbf442214fbf810f94c73aedee0a941e2618cbd0"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.1/ghostrow-1.0.1-macos-x64.tar.gz"
      sha256 "1e6c7b8f040bee99aabb024978e028208db935918ee5dc13eb1866e4c2b6fe0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.1/ghostrow-1.0.1-linux-arm64.tar.gz"
      sha256 "111ba69d740691a73653607283cf45ce37351493b6d11db37d5bf21136a4c948"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.0.1/ghostrow-1.0.1-linux-x64.tar.gz"
      sha256 "c85b8d3fa90c079fb843d7e55e51ac59b0d6fe1331a01a23613c07569ba64535"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
