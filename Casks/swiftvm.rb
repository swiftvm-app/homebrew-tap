cask "swiftvm" do
  version "1.18.0"
  sha256 "a8c7b918ee93e9fc429258f6cbfaa269d21cf00c75cbac528fd6fc14e9e42870"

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
