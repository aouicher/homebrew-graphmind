cask "graphmind" do
  version "0.3.12"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.12/GraphMind-macos-arm64.dmg"
    sha256 "efb3c03899c12031bc9bada34b92e86e248864ba3b94f3463939141fd1573d00"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.12/GraphMind-macos-x64.dmg"
    sha256 "7052ce5428959114c9075a5af3afbfd5a54177293ecedbb66d7bfa3f1eab6be6"
  end

  name "GraphMind"
  desc "Local-first code intelligence with MCP server"
  homepage "https://getgraphmind.com"

  app "GraphMind.app"

  zap trash: [
    "~/.graphmind",
    "~/Library/Application Support/GraphMind",
    "~/Library/Preferences/com.graphmind.app.plist",
    "~/Library/Caches/com.graphmind.app",
  ]
end
