class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.8.0/svm-macos-arm64.tar.gz"
      sha256 "fa96c6d7219204b8a4d79b30d9667f919605085364198e1ce519977100ab72fd"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.8.0/svm-macos-x86_64.tar.gz"
      sha256 "976711f247560d789c3cbf2f76cca9db850c0edbe31519de69cc4d150ff792f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.8.0/svm-linux-arm64.tar.gz"
      sha256 "f947b9b2335ec2c1ad63d5a42f6c678c91fe8945ecc086c6139615511180b59a"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.8.0/svm-linux-x86_64.tar.gz"
      sha256 "df00d4c9e302469fcf4123ee4eab683383ad70c7fe3479eab485f88392d219c1"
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
