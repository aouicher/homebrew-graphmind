cask "graphmind" do
  version "0.3.22"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.22/GraphMind-macos-arm64.dmg"
    sha256 "a4c3b3387383b9d07920343ed485f8d16a3458f69700b88c61728bb05e8d219e"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.22/GraphMind-macos-x64.dmg"
    sha256 "a4489d745767f2780a32b7953e875cfc5d6e62b5bd84065bd90652b6f7dd164d"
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
