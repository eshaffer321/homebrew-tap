class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0/secondchair-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f3019817ac50d96c68412f9ce4d8e5a0344c1d660479ef77b6fcd03b63703a24"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0/secondchair-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1837bdd9b413a45b634a74e1014d7c3979e50984d2db752ec4acf5001b93be5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0/secondchair-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78077370d65c6dd15cea3a688e64ab355ba166b70638af236943211aa73e0ad1"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0/secondchair-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c19b67f2e6ab3dde55a383c202efe21019e635884aa86be2f50c33548d2bcc07"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
