class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.3.0/secondchair-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e483c1f4f851188f6677e83284ed434ad7cd92a0f314fe3d047013ab11e70ac"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.3.0/secondchair-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "8e6a6834a37b97a000f6dd0fc6692e5adc55891006bb03dcb61afb81d7b49183"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.3.0/secondchair-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23252051f6bebd9e6f7ccb9b888fe6384308117edf94fc8a1681d049d9920f1c"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.3.0/secondchair-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b637ad018c8fc18b5cee929dad4ad90be957a15d34cf1bb1ccde916a241c065"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
