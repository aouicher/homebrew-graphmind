cask "graphmind" do
  version "0.3.8"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.8/GraphMind-macos-arm64.dmg"
    sha256 "6c9108bb14491b8156ed04bd44c76120ba4bebb034b72e71f928637901a5693e"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.8/GraphMind-macos-x64.dmg"
    sha256 "0fe76d4d7cf1fe1e188b7992cdbcc3902b8e21507707552409d182721fb34c46"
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
