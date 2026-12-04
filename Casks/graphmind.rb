cask "graphmind" do
  version "0.3.20"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.20/GraphMind-macos-arm64.dmg"
    sha256 "ac4917d22720a166941d1d71442399cf2dfdea6238b96ec00a69499ff57f2ec0"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.20/GraphMind-macos-x64.dmg"
    sha256 "d1e66178ccae96f433799e57ed4b17afe700e5f1691c00fbb1d9344a3f892a3c"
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
