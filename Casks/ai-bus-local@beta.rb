cask "ai-bus-local@beta" do
  version "0.3.0"
  sha256 "c8f849467f2d01094dbc5ae3bf47b0ef7c2f25498e1def0b2f777668fa9408ab"

  url "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local/releases/download/#{version}/AI-Bus-Local-#{version}-mac-arm64.zip"
  name "AI Bus Local"
  desc "Window on the aibus task bus that runs on your computer"
  homepage "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local"

  conflicts_with cask: "ai-bus-local"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AI Bus Local.app"

  zap trash: [
    "~/Library/Application Support/AI Bus Local",
    "~/Library/Preferences/nl.thevoscache.aibuslocal.plist",
  ]

  caveats <<~EOS
    This is the beta: the newest release, for people who like to test.

    AI Bus Local needs aibus 0.6.0 or newer, set up and on your PATH.

    The app is not signed by an Apple developer, so macOS blocks it the first time,
    also after an upgrade. To open it:
      1. Open the app and click Done.
      2. In System Settings > Privacy & Security, click Open Anyway.

    To go back to the normal version:
      brew uninstall --cask ai-bus-local@beta
      brew install --cask ai-bus-local
  EOS
end
