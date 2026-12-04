cask "graphmind" do
  version "0.3.19"

  on_arm do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.19/GraphMind-macos-arm64.dmg"
    sha256 "d04f08fbef71d4d1cb104a9c15ed8eeeafc6124c88069dd990d5b80ec2077c73"
  end

  on_intel do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.19/GraphMind-macos-x64.dmg"
    sha256 "76b068413c4d72b681b9226c93f76d5ba186b872b2614fb9bc7eff1d9a37d895"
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
