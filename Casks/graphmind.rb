cask "graphmind" do
  version "0.3.16"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.16/GraphMind-macos-arm64.dmg"
    sha256 "397baeabb671a280e052dc754b160ec0e49f16de51bac0ff4a70a5338ccb67ae"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.16/GraphMind-macos-x64.dmg"
    sha256 "0d6d6fbea99a4b9da1b035007f6c6205a23d88e5ec1b685ba966f49f7c3d6390"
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
