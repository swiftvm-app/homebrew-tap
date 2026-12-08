class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.7.0/svm-macos-arm64.tar.gz"
      sha256 "edc0fef1fcf88ce266d2b599f4b67a30cfedba03345c1ab4092f60d544585f28"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.7.0/svm-macos-x86_64.tar.gz"
      sha256 "7cb33a3c692527274484ccdf3f67e3c966faf3bb582a6812e6037922743d1dea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.7.0/svm-linux-arm64.tar.gz"
      sha256 "68b83d155e477934de0ee4f69715e1d0b07f7cf2a1dfe3d001b89e270bc3de1a"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.7.0/svm-linux-x86_64.tar.gz"
      sha256 "858741d36da22c0fb052f89bdddef199da8d8911bdc5f8b6dfe603bf8d83bf17"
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
