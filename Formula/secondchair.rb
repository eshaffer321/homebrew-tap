class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.6/secondchair-v0.1.0-alpha.6-aarch64-apple-darwin.tar.gz"
      sha256 "35dec6068f52b515c26f1fb3b8f9dc0fe256ef9a2d6b84fb875ed1538258db73"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.6/secondchair-v0.1.0-alpha.6-x86_64-apple-darwin.tar.gz"
      sha256 "6430e93e0f46f55aa0f8f37afa772e7fd0274e25ac66831ba9360688d50bf907"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.6/secondchair-v0.1.0-alpha.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86548b62c9829d215aebba6febaed379efa4c59c854571ed3323666edb21df13"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.6/secondchair-v0.1.0-alpha.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d7177093d3f96af6c27d434c1bd812ca0c12f5a89e8fe7172b0a828fa97f493"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
