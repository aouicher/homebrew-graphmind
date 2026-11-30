cask "graphmind" do
  version "0.3.13"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.13/GraphMind-macos-arm64.dmg"
    sha256 "7314d5478e1f998c08c47bdb9c925f5aeaa26e8c8649a24dcee543a845224182"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.13/GraphMind-macos-x64.dmg"
    sha256 "d379049b1cdf23e67f2d7d4eb038d5630d6783b4fb319d51bc78ceab5ad8cbdf"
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
