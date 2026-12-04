cask "graphmind" do
  version "0.3.17"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.17/GraphMind-macos-arm64.dmg"
    sha256 "d195d39ca59f70787f09de15fb8aaf4b23d2e17465d97440a9cd287dd4a90473"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.17/GraphMind-macos-x64.dmg"
    sha256 "bd5334017c42192ce0cc0077493eb32aa1503de0da398431746285e25f6220ac"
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
