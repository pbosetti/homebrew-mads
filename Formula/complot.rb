class Complot < Formula
  desc "Real-time plotting from the shell, loosely inspired by the grammar of graphics"
  homepage "https://github.com/pbosetti/complot"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pbosetti/complot/releases/download/v0.4.0/complot-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1e27dd2656a38c8d441103944ce25399699227fdad797db2226a6250c924ccd"
    end
    on_intel do
      url "https://github.com/pbosetti/complot/releases/download/v0.4.0/complot-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "48160370c984e4699baa40ef3d70222b2cb3e5ffeafac22bc6ea1a7abd8c5370"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pbosetti/complot/releases/download/v0.4.0/complot-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b15f6abbfddf26ff59ff10fa4a9ee87ab950dc2e34e8178f182e4d4ac7b8753d"
    end
    on_intel do
      url "https://github.com/pbosetti/complot/releases/download/v0.4.0/complot-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "835cc3fd1dae7fe8a97698629c82fe2a2683b0d5d968adf0e5168cd63479eac5"
    end
  end

  def install
    bin.install "complot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/complot -V")
  end
end
