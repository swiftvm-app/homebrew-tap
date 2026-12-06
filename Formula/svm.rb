class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.5.0/svm-macos-arm64.tar.gz"
      sha256 "994171514587276fbb65e376096b32a90b190c1a781f4362c38e9b66183ebe5b"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.5.0/svm-macos-x86_64.tar.gz"
      sha256 "dd653387aa59522f0e7338cec1620b2d779e14de1012a73a1645a015e32f56ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.5.0/svm-linux-arm64.tar.gz"
      sha256 "779daf9fe41238804d9e47b3ac5636d220a0ce538a576f67f8457624f51faa26"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.5.0/svm-linux-x86_64.tar.gz"
      sha256 "ccdef9ecc43caaf8f37ea4a3b1b5b6a11d4b7a4aff74e5d22ee42f7c0e0ec2a0"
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
