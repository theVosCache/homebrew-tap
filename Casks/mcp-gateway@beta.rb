cask "mcp-gateway@beta" do
  version "0.8.0"
  sha256 "6962da48846862a7074f204f742153a4e4a19e295f305f5f6f4c317ab57af96e"

  url "https://github.com/theVosCache/mcp-suite-gateway/releases/download/#{version}/mcp-gateway"
  name "MCP Gateway"
  desc "Single local MCP entry for every client, with many upstream servers behind it"
  homepage "https://github.com/theVosCache/mcp-suite-gateway"

  conflicts_with cask: "mcp-gateway"
  depends_on formula: "php"
  container type: :naked

  binary "mcp-gateway"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/mcp-gateway", "serve:stop"],
  }

  caveats <<~EOS
    This is the beta: the newest release, for people who like to test.

    If you used `mcp-gateway service:install`, remove the launchd agent before you uninstall:
      mcp-gateway service:uninstall

    To go back to the normal version:
      brew uninstall --cask mcp-gateway@beta
      brew install --cask mcp-gateway

    Version 0.7.0 cannot read a `config.yaml` with server groups: take the `group` lines out
    before you go back to it.
  EOS
end
