class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.11/graphmind-cli-macos-arm64"
      sha256 "de62b9d09bc015d080b83cba701006e1f22e4c09ba083932177864caa04eeac8"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.11/graphmind-cli-macos-x64"
      sha256 "ed6c5a99ebb29df97649bed7c7e3650237bc3c00c728f37e7f005b8c7b4f9dd6"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.11/graphmind-cli-linux-x64"
    sha256 "0322170a6c5834218ffa01377507a02d40ce5f5d47e90c3fe49fc85e231713cb"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
