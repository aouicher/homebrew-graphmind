cask "graphmind" do
  version "0.3.10"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.10/GraphMind-macos-arm64.dmg"
    sha256 "46f6c727f216535c7ff7547c887e8a050407e9e034e72b6cac1b6e521fa8f2de"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.10/GraphMind-macos-x64.dmg"
    sha256 "18264da94799a4dd821b3f6741d07990cd139318c82ff72333234b011fcdfb22"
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
