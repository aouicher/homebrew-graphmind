cask "graphmind" do
  version "0.3.21"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.21/GraphMind-macos-arm64.dmg"
    sha256 "9680b1028c6c5798e4e310d7a6f134b9188ce089f293b2c307b7c01ccc8045bb"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.21/GraphMind-macos-x64.dmg"
    sha256 "08848e82ec00898895474df074b40de164b58f18c27a3768bdd8779d6f7033d0"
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
