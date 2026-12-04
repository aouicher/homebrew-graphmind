cask "graphmind" do
  version "0.3.18"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.18/GraphMind-macos-arm64.dmg"
    sha256 "a48777ffe7ea2cb664d34f321d36a15ab9bc0e06e668fed4e875be4c18764950"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.18/GraphMind-macos-x64.dmg"
    sha256 "601c268806ef3b245e2cc3a2e74e782d557fce24ed39b6c21f28189bb53e8961"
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
