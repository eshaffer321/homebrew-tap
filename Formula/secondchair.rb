class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.0/secondchair-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "1676e5e9845c0d88616e097167d9ba22fd9ec006ed20979e75050a69a867ee84"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.0/secondchair-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f0883fd3276ae6f85bbe4132e74bb234f92589399d5c234fc4cb3230869cbfc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.0/secondchair-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11fc9c7116ee59b564ea74240bb417f36232ee10f6ab932a10c92190ba69c3f8"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.0/secondchair-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1de2abc8b5941dddfc8f6140caa06db58408d16084a49ae8a1b52e7b49fc1e60"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
