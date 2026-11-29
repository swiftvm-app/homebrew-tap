class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.0/svm-macos-arm64.tar.gz"
      sha256 "ea837a644121719880e6c64ac7286d1248516377663d3d25e262b1a7f7523a2d"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.0/svm-macos-x86_64.tar.gz"
      sha256 "82587a01a84ddab90161d5856af2eb1e8ca6e23c389e01ae03d973f94e211146"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.0/svm-linux-arm64.tar.gz"
      sha256 "6c69070fc1b8f3056404e332b9516423a46a44a4181e1a9213c697c12f8f7ae2"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.0/svm-linux-x86_64.tar.gz"
      sha256 "222bfa9ce5a5c1b6a0a6939a3cacc7d09f714cb6fc3f8842ce90a782144cb90f"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"svm"
  end

  def caveats
    on_linux do
      <<~TEXT
        Machines need /dev/kvm: add your user to the kvm group, and log in again.
      TEXT
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/svm version")
  end
end
