cask "graphmind" do
  version "0.3.11"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.11/GraphMind-macos-arm64.dmg"
    sha256 "2d5ebfdd1f66ba73f68b9564625f8c6e3374bb184a57a3783eb9f0dcbcf3c1d4"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.11/GraphMind-macos-x64.dmg"
    sha256 "fb106a6fca66d55d95d3bc4126ad7fb8c9f6e9b9e9ae627d0bb8709ea032575e"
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
