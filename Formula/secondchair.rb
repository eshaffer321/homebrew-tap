class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.2/secondchair-v0.1.0-alpha.2-aarch64-apple-darwin.tar.gz"
      sha256 "40d88cd70c9291a8b0ad042fca86852b19d6e40a462156e785c3fd008b122394"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.2/secondchair-v0.1.0-alpha.2-x86_64-apple-darwin.tar.gz"
      sha256 "9c94607fcbb732776f5532cb6746140e4f45b43c3f7ba14fe2fb0eb706f1f3c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.2/secondchair-v0.1.0-alpha.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "717c6217f7cb3eb781e49463f10ef5f8925989b3067501f9dcbfba91d2cd093f"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.1.0-alpha.2/secondchair-v0.1.0-alpha.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d02c4668a5136c034114aa7163c36fe09d837c1e1396a603997b1c474c84f3e"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
