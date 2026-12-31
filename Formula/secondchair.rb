class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.10.0/secondchair-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "38d309e3ce9770e124776a68d3971dae9820b82f354b88568ff5fcab520fcfa4"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.10.0/secondchair-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "a44166ed752ee274235d823890eba6bd0be50917167987e06c06d4bfeaa13032"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.10.0/secondchair-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f55508912de31e94b304664bc02196053dac29e32f97c068b5054ba305422a33"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.10.0/secondchair-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f963e2eaad64bd73407fb661f0c86da88c233c3139010eb96dce536922cea33"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
