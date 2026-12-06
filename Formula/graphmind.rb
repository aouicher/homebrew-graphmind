class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.24"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.24/graphmind-cli-macos-arm64"
      sha256 "015298c3cdf8b96e50dcb4a293750e61577f875dabf6a0c77314bebb1f484f21"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.24/graphmind-cli-macos-x64"
      sha256 "0ec0f51a4699c1677f25edbd27dadae64fe6c19e08680fbbe1bbd73d238ba527"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.24/graphmind-cli-linux-x64"
    sha256 "b9a8a796a61f19f37e49bbcef329c5af7a604b34f4407d1cf54526c2ff536eca"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
