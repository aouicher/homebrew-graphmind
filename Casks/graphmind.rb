cask "graphmind" do
  version "0.3.26"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.26/GraphMind-macos-arm64.dmg"
    sha256 "9ec24cb2b71f5fce0e96678f6e9b913fa14bf6ea5fe4393ac66e41ccf32b0619"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.26/GraphMind-macos-x64.dmg"
    sha256 "aa76d6d4ad79989cc06cf0532415526c5b147f0d91cc28dbb08bfee848b6ac5c"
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
