cask "aibus@beta" do
  version "0.10.0"
  sha256 "9044cd762dacb4ff4d2e729abd91cdb4f5f8c37619e0d95e6ddbf3166271750a"

  url "https://github.com/theVosCache/ai-bus-mcp/releases/download/#{version}/aibus"
  name "aibus"
  desc "Local task bus between AI agents over MCP"
  homepage "https://github.com/theVosCache/ai-bus-mcp"

  conflicts_with cask: "aibus"
  depends_on formula: "php"
  container type: :naked

  binary "aibus"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/aibus", "serve:stop"],
  }

  caveats <<~EOS
    This is the beta: the newest release, for people who like to test.

    If you used `aibus service:install`, remove the launchd agent before you uninstall:
      aibus service:uninstall

    To go back to the normal version:
      brew uninstall --cask aibus@beta
      brew install --cask aibus
  EOS
end
