cask "graphmind" do
  version "0.3.9"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.9/GraphMind-macos-arm64.dmg"
    sha256 "2bd31895644f0565d007410c03175a529a28125f5da997b525bee2f28456ebb0"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.9/GraphMind-macos-x64.dmg"
    sha256 "0b1e02ad820277a260a83848b9dc4799ed17899e07d393a8dfb3efbd6afcdfed"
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
