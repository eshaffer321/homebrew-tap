class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.5.0/secondchair-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a4cfb557a378d77fd49c9aa14d0cf984a6c5832ada15ddaefbd6058dbaa68507"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.5.0/secondchair-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "76dd5f83d208cfcba43d4117719bcdf82a11606053cc021347e0e725866f06a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.5.0/secondchair-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26dc90ac83a308f7e5466551b5948212aaa236885493f2be0e43b687db19d948"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.5.0/secondchair-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "001f5836dcd0edd0f0b7fd5dafa4379bef2f74efaae11c01e9f7632ece4da714"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
