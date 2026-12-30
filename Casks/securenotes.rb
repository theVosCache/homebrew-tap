cask "securenotes" do
  version "0.5.0"
  sha256 "6e66a13d6f246cc7bf1419fdc7adef936073bf91a15bc664c765400f4500088d"

  url "https://github.com/theVosCache/mcp-suite-secure-notes-mcp/releases/download/#{version}/securenotes"
  name "Secure Notes"
  desc "Encrypted notes in projects and spaces, for you and your AI agents"
  homepage "https://github.com/theVosCache/mcp-suite-secure-notes-mcp"

  depends_on formula: "php"
  container type: :naked

  binary "securenotes"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/securenotes", "serve:stop"],
  }
end
