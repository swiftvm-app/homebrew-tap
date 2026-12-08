class Svm < Formula
  desc "Linux virtual machines for AI agents"
  homepage "https://github.com/swiftvm-app/cli"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.6.0/svm-macos-arm64.tar.gz"
      sha256 "49bd5660098b62b4f91af4282ad560d752198491825912f72a0eced3e79dfaa5"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.6.0/svm-macos-x86_64.tar.gz"
      sha256 "000a1935d12ba07f46b06499e4ba47c9386152a2126709808aeb7961f5ce1d8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.6.0/svm-linux-arm64.tar.gz"
      sha256 "bb96b930b4b54f95e0d5d0980d119e263cf4f52185a3b3d24db33a04cb4fd6b5"
    end
    on_intel do
      url "https://github.com/swiftvm-app/cli/releases/download/v0.6.0/svm-linux-x86_64.tar.gz"
      sha256 "66181702447ed60f6309e2e997a5de08fd4f60bf8658acac390616c893d6eb9f"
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
