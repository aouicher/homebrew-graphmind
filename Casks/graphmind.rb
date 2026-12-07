cask "graphmind" do
  version "0.3.25"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.25/GraphMind-macos-arm64.dmg"
    sha256 "f330e88b740b6c49e12e96106972a207436069c1a7e3bd6a25b021564830acab"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.25/GraphMind-macos-x64.dmg"
    sha256 "2078e7669c360dcb8aabe916677ba36dbaa54155457d5f68e2f166802999ba42"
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
