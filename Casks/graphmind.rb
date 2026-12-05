cask "graphmind" do
  version "0.3.23"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.23/GraphMind-macos-arm64.dmg"
    sha256 "a44afd41cae8b5078980d964952e13aade23b79b5a4cbe54307d0f9bccd47fa0"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.23/GraphMind-macos-x64.dmg"
    sha256 "109daa3828697db59dc542ecdabdb199014d9fbff4b0e6a92dd629ffe2a25f49"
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
