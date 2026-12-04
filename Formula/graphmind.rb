class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.20"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.20/graphmind-cli-macos-arm64"
      sha256 "361d71f1be42f3256abec62b6ae6072f405d0715be0d033b6d542e6abc249b75"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.20/graphmind-cli-macos-x64"
      sha256 "e906994275db539f1ea60ed3a6c9d2fdf5dfea27352adef98a954964d8620eb6"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.20/graphmind-cli-linux-x64"
    sha256 "dfebf0e2fe75862ad7f1c7204dcda96bc7998818a1a6b9988fb8922e98e510d0"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
