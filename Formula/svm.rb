class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.1/svm-macos-arm64.tar.gz"
      sha256 "6385935b21b10d31e3fc8afd2b635f7df91f9d2e5771a5e53899b313f3713adb"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.1/svm-macos-x86_64.tar.gz"
      sha256 "bed0d6e4c268450f277e4e1f380c5d8e324bfbd7458f31c316083d7d69bd8ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.1/svm-linux-arm64.tar.gz"
      sha256 "5ef00e726ccdf28121c9f64d0d2d9fbe6635ff0a3362657e3a0eb4f83a11a9b6"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.3.1/svm-linux-x86_64.tar.gz"
      sha256 "ab9805f2bd9bbb9869be03bba7015e937b3324041d718d3add3a8bda5fd9a562"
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
