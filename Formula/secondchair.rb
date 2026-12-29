class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.0/secondchair-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "36ac0e369a269ced7d49d5dd01fe49ed5028addcfc020b0d505b1d5d3b5f8f40"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.0/secondchair-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3571da94697ddbb8d5ca3f1740befa44b2928cb381756fd06c93ecfbb6860c19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.0/secondchair-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c121f29f8c65c9c2674d1806465eab8758b0bf69ac02e229a9ba057f32793bde"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.4.0/secondchair-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e4193ae68ee29bf0c1de93aa403d507d29d58b6062db3421aeecd0d1407d037"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
