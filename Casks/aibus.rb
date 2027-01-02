cask "aibus" do
  version "0.8.0"
  sha256 "c776ad7cbc5ec591f1dc403b7b442373504d846f43a40474553c6850c69eefbe"

  url "https://github.com/theVosCache/ai-bus-mcp/releases/download/#{version}/aibus"
  name "aibus"
  desc "Local task bus between AI agents over MCP"
  homepage "https://github.com/theVosCache/ai-bus-mcp"

  conflicts_with cask: "aibus@beta"
  depends_on formula: "php"
  container type: :naked

  binary "aibus"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/aibus", "serve:stop"],
  }

  caveats <<~EOS
    If you used `aibus service:install`, remove the launchd agent before you uninstall:
      aibus service:uninstall
  EOS
end
