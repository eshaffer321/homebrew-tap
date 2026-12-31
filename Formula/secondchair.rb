class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.9.0/secondchair-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "7583dfe92bfb228be0657edc1778445cd1c9eae6e3d662a795ccc331996ba4cb"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.9.0/secondchair-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "34c8a6f3bff2a30ac2a906f0ab2a0c365a1f30ef7815b1060064a695739eb9d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.9.0/secondchair-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcabb999bfe85b31f2bd6f7c3544d51bc8df2d672710189c2271bf0d20507d41"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.9.0/secondchair-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0599eafc2d8ab99655ec0c5796ca5acd31fb3286c8ff4a5262404939d4ed0bc0"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
