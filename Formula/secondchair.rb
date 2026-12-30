class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.7.0/secondchair-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "fe2dc6aa437500db5b7f2a86abaccc1e935bcc9cce0e6065311b988f818d0bc4"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.7.0/secondchair-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac099d3cb64089ed1f7292b40b1e3e0eac6f4255f9968f34d6daf412c7236495"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.7.0/secondchair-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fc791646223e83538f11275d9c867866a3df0b81bb581cd99773e95d2e3f3ea"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.7.0/secondchair-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "976d472500ed36a2659b60b8e590785e898f66792be526ee51519c1d2b87632d"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
