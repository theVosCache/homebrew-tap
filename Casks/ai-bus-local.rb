cask "ai-bus-local" do
  version "0.1.0"
  sha256 "05b9ca60bb648635567aa6daf30d773116f7ec095424a21494d5562f1392ecdc"

  url "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local/releases/download/#{version}/AI-Bus-Local-#{version}-mac-arm64.zip"
  name "AI Bus Local"
  desc "Window on the aibus task bus that runs on your computer"
  homepage "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AI Bus Local.app"

  zap trash: [
    "~/Library/Application Support/AI Bus Local",
    "~/Library/Preferences/nl.thevoscache.aibuslocal.plist",
  ]

  caveats <<~EOS
    AI Bus Local needs aibus 0.6.0 or newer, set up and on your PATH.

    The app is not signed by an Apple developer, so macOS blocks it the first time,
    also after an upgrade. To open it:
      1. Open the app and click Done.
      2. In System Settings > Privacy & Security, click Open Anyway.
  EOS
end
