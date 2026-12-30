cask "togglmultitimer" do
  version "0.3.0"
  sha256 "7c35b981c3ee0fad1c87f1ba60de41f2a8e4580564912730dcdd0f252c0b7339"

  url "https://github.com/theVosCache/mcp-suite-toggl-multi-timer-mcp/releases/download/#{version}/togglmultitimer"
  name "Toggl Multi Timer"
  desc "Timers in several workspaces side by side, booked into Toggl or locally"
  homepage "https://github.com/theVosCache/mcp-suite-toggl-multi-timer-mcp"

  depends_on formula: "php"
  container type: :naked

  binary "togglmultitimer"

  uninstall early_script: {
    executable: "#{HOMEBREW_PREFIX}/opt/php/bin/php",
    args:       ["#{staged_path}/togglmultitimer", "serve:stop"],
  }
end
