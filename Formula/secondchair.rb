class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.7/secondchair-v0.1.0-alpha.7-aarch64-apple-darwin.tar.gz"
      sha256 "cf08ccf9e0b45f64930a5d70be700cf40cfe26fb9e3832d8552c312ddae9e7fb"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.7/secondchair-v0.1.0-alpha.7-x86_64-apple-darwin.tar.gz"
      sha256 "5f718c2b110b1c22ead70fe163fdbf2177434811294b3dd895f6cb88c141ba74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.7/secondchair-v0.1.0-alpha.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11da4a1139e025dd6826122ceba5d6a8f2f8ce3d1ae4fd75f6eb6a9a533cd6a2"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.7/secondchair-v0.1.0-alpha.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f57819a6f6b68994ab0ac2400f93ee55c269e4f57d28f1e577dbea367b5e326"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
