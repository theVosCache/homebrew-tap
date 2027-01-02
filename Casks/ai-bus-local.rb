cask "ai-bus-local" do
  version "0.2.0"
  sha256 "eda47e583bfe54f47c64638dcdec0488aec6598644576e003ac0d3d1c0e03603"

  url "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local/releases/download/#{version}/AI-Bus-Local-#{version}-mac-arm64.zip"
  name "AI Bus Local"
  desc "Window on the aibus task bus that runs on your computer"
  homepage "https://github.com/theVosCache/mcp-suite-ai-bus-mcp-local"

  conflicts_with cask: "ai-bus-local@beta"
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
