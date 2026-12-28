class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.3/secondchair-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "8994c2379cbac320d2df83657512c09fdfa548e65986d707d4c28faf24787b96"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.3/secondchair-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "6ceb44b093560ff7797a3d460c925766d13bccefd5a7e3c66cd4e6992fd83dd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.3/secondchair-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "766c332ce9a2cac2af3bc75a848ed2b8b564eec6ad9bc8928c018b237a8ccba2"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.3/secondchair-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8735fed23dc8790c3aaae0eeeb6e6990334eeede3081b13bdcaf53bba59b683b"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
