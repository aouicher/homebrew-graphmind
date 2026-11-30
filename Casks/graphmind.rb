cask "graphmind" do
  version "0.3.14"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.14/GraphMind-macos-arm64.dmg"
    sha256 "0219dda01339ceadc9a1c6aa6793cf6989f70b46168f4dd0026bc2cccf692c55"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.14/GraphMind-macos-x64.dmg"
    sha256 "437c90ec29d912f30001d981d6e59480c0d3ede40750c50b4cbc7223fafde1c3"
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
