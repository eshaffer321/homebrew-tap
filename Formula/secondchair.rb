class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.0/secondchair-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f59a0ae5ed4b25059dce2a4a1c3e96c708ee31db24a5872e3ff077160224c2f7"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.0/secondchair-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "611ef74b671854b2b068cf2239f54c2ed936803d974b668481ed9e51f7e76919"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.0/secondchair-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "590cf1a6b9aa41d62621592a3dc6283ad8ab80e2570aca4d0a325e2719acebe3"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.0/secondchair-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a089146b8d8f4bbca2510a2c3b7cdaf36092bac88b4acfa859e4ea79a86e5567"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
