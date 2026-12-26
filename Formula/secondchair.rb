class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.1/secondchair-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b465cc85e0145d788054634e758a25233744b605c1ea9015ddaee854570427f"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.1/secondchair-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "13a175e2485b3f6f8881f395935cdbe88d1e0a5d73b5ccbb142ca982d233b125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.1/secondchair-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac7a446602d8e4a008cb98adbd2dc49fa53ba92c69d827f5e387dcfec0e464bf"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.2.1/secondchair-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94f0d043b2ee37ab49891e1eec9e5287cb957979ce39a85eefeb6549c7296653"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
