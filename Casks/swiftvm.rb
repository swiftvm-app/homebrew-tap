cask "swiftvm" do
  version "1.19.0"
  sha256 "d55b57440a7fe4de989c6784a64c3428f92b7709126e541eb710a120fbabe827"

  url "https://github.com/swiftvm-app/swiftvm/releases/download/v#{version}/SwiftVM-#{version}.dmg"
  name "SwiftVM"
  desc "Run macOS and Linux virtual machines"
  homepage "https://github.com/swiftvm-app/swiftvm"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "swiftvm-cli"
  depends_on arch: :arm64

  app "SwiftVM.app"
  binary "#{appdir}/SwiftVM.app/Contents/Helpers/swiftvm"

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
