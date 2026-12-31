class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.8.0/secondchair-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddc986b30da2a47044b4afcf5c63b1fa75debff153420b385732cd421d3cb71f"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.8.0/secondchair-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "98673a6269e74e8ea2d2a79050c4e12e5010bff5acc5d3a4da9dc0aa033d5d78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.8.0/secondchair-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fdb0a43e58177311920c908d9abf699318452cfe03444164d7669764f0d31b54"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.8.0/secondchair-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ff8c5dee10c6aa5b8fec68113f689ff4151968b74efe61ca29cb4ac80cb6d1f"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
