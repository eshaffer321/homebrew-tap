class Secondchair < Formula
  desc "Stateful, quota-aware failover router for local and GitHub AI code reviewers"
  homepage "https://github.com/eshaffer321/secondchair"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.1/secondchair-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "02b528614485c531e910f46eec519d0b39ca444a78579c24f6bfb7feeb73306d"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.1/secondchair-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "7ad0bf2ebf395183007174eef984977d400c517589ade0c38178cfc1902e318e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.1/secondchair-v0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8aceaa6f1185a63c2bce9695905b106136f985506edccd711908942411430a8a"
    end
    on_intel do
      url "https://github.com/eshaffer321/secondchair/releases/download/v0.6.1/secondchair-v0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e086e29c1174a19a3384af54609f55c37108d0dcd5afdfe6c59ea1af37da84b3"
    end
  end

  def install
    bin.install "secondchair"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secondchair --version")
  end
end
