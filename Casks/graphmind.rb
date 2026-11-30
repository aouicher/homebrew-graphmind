cask "graphmind" do
  version "0.3.15"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.15/GraphMind-macos-arm64.dmg"
    sha256 "505886116323b448ad7ec452a43c7414c0e305965bbc404830f679b399781964"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.15/GraphMind-macos-x64.dmg"
    sha256 "7d50cd84898ba981d15a7215eca86c3ec36511b74b31958d3422d65598cbff09"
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
