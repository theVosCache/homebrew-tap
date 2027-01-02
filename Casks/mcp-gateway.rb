cask "mcp-gateway" do
  version "0.7.0"
  sha256 "c5bd83307b75e4f18bfd6a793373c13cdc79fbb74ac58fc64471dd00eea02ae0"

  url "https://github.com/theVosCache/mcp-suite-gateway/releases/download/#{version}/mcp-gateway"
  name "MCP Gateway"
  desc "Single local MCP entry for every client, with many upstream servers behind it"
  homepage "https://github.com/theVosCache/mcp-suite-gateway"

  conflicts_with cask: "mcp-gateway@beta"
  depends_on formula: "php"
  container type: :naked

  binary "mcp-gateway"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/mcp-gateway", "serve:stop"],
  }

  caveats <<~EOS
    If you used `mcp-gateway service:install`, remove the launchd agent before you uninstall:
      mcp-gateway service:uninstall
  EOS
end
