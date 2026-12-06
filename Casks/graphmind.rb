cask "graphmind" do
  version "0.3.24"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.24/GraphMind-macos-arm64.dmg"
    sha256 "e190baa9e275fd8a2d96a1821b9633ae0f12cb7de0d248eb68ad3a7b75721854"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.24/GraphMind-macos-x64.dmg"
    sha256 "d599dafd4858c93aafae415fabfe9c989a82d3a9b2873df032e1b3f329fa0650"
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
