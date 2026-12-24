class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.5/secondchair-v0.1.0-alpha.5-aarch64-apple-darwin.tar.gz"
      sha256 "f8f94eedf7efd41fdd71ebab86837a3323c1e406885a8c0d9ab3469817765219"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.5/secondchair-v0.1.0-alpha.5-x86_64-apple-darwin.tar.gz"
      sha256 "8b00235d877dc71a225027cbbcf9b44ba84dd030c1a4b5fe33b16b47a34ac6c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.5/secondchair-v0.1.0-alpha.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26a07871d02f4d2a3a44697e145b4b1b32ece3db133b746f6b18b4701e00d548"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.5/secondchair-v0.1.0-alpha.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf92151618bdca530b66a8509f1423a3c1a76d5df38151fd1aec8f394b03bfaf"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
