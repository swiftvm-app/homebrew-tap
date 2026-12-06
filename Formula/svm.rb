class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.4.0/svm-macos-arm64.tar.gz"
      sha256 "3cb01ea8eaba1006c895f5cdab89e027c960bd22c1894faf337d08e0f380ce85"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.4.0/svm-macos-x86_64.tar.gz"
      sha256 "5c89dcab545e0f193aee8b86613681919b51db462e6fb81850118b7d26bde488"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.4.0/svm-linux-arm64.tar.gz"
      sha256 "dd13686d8e8752608cc459ee40900ed6e5054fb740d7034f6af426f17de69dda"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.4.0/svm-linux-x86_64.tar.gz"
      sha256 "aa1589373fb9b49ebdd9b1920b2885a839e02497204383dd710d35831d779942"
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
