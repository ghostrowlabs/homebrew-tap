class Ghostrow < Formula
  desc "Realistic, consistent test data from your database schema"
  homepage "https://ghostrow.com"
  version "1.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.3.0/ghostrow-1.3.0-macos-arm64.tar.gz"
      sha256 "de7a471c027634f98c77431c62c2f905916ce5265aacc1949d8465af34492216"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.3.0/ghostrow-1.3.0-macos-x64.tar.gz"
      sha256 "298cfd4da55a846ec86a31cfdf303e07ff08ae50ec4d39c35dba05404c3f758d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.3.0/ghostrow-1.3.0-linux-arm64.tar.gz"
      sha256 "62f37bf1f62377c6b9e93efcd227d0f4f407bd49132a185a11203c3d7a789792"
    end
    on_intel do
      url "https://github.com/ghostrowlabs/ghostrow/releases/download/v1.3.0/ghostrow-1.3.0-linux-x64.tar.gz"
      sha256 "f4275d7bd67ad89942299875f249993b32bf52c40600a42032bb1a1596bc45b5"
    end
  end

  def install
    bin.install "ghostrow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghostrow --version")
  end
end
