class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.2/secondchair-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "76ef2029c6582bad6b1a4b4a2862492372ccb4a3b7562256ece38266481dfa19"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.2/secondchair-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "7814605c77418d9d1e9c469bbe36057b8670b04f09dc47264ba88b0b36cc5028"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.2/secondchair-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "287cdbda363000d12dabc942953673ab8d6ad99844f2669eada42a8aad48b3d9"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.2/secondchair-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c94bc0229417668093b5cffc9f41f2b271b065485e754b66ef91c4485e0c59d8"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
