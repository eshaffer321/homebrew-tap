class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.1/secondchair-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "f9a20b7e02872b9fe042f770a3c4b0dd0d47a1c3b5bb82b53b80c0a6b3a173e0"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.1/secondchair-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "2dee54e71b39151c36378ae905ea2dd544bbf8990a24d93c25471e6e8f264f63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.1/secondchair-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6de88b544a4a85b2079f3308f2c8370406ca4bab9e32dbccb067f82cd409eb5f"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.1/secondchair-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c16f6d371254ff558ca498316008d3d9d98b602616d148972b2640b8fbc35045"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
