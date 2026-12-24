cask "swiftvm-cli" do
  version "1.20.0"
  sha256 "e25e4ba2a09c489348983d6d3fd6bd986f5ee1767e3caa0a35596eaf8046d8b7"

  url "https://github.com/swiftvm-app/swiftvm/releases/download/v#{version}/swiftvm-cli-#{version}-macos-arm64.tar.gz"
  name "SwiftVM CLI"
  desc "Run virtual machines from the command line"
  homepage "https://github.com/swiftvm-app/swiftvm"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "swiftvm"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  binary "SwiftVM Host.app/Contents/MacOS/swiftvm"

  uninstall launchctl: "com.swiftvm.app.host"

  # The virtual machines, in ~/Library/Application Support/SwiftVM, are left alone on purpose.
  zap trash: [
    "~/Library/Caches/SwiftVM",
    "~/Library/Caches/com.swiftvm.app",
    "~/Library/HTTPStorages/com.swiftvm.app",
    "~/Library/LaunchAgents/com.swiftvm.app.host.plist",
    "~/Library/Preferences/com.swiftvm.app.plist",
    "~/Library/Saved Application State/com.swiftvm.app.savedState",
  ]

  caveats <<~EOS
    Upgrading or reinstalling suspends running machines (or shuts down those that can't suspend)
    and cancels unfinished creations. Start the machines and retry the creations afterwards.
  EOS
end
