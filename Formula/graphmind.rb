class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.8/graphmind-cli-macos-arm64"
      sha256 "588edb94167f49a5fb91e0189d0594d4c8a496797692efe6938df689c5a4fdcf"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.8/graphmind-cli-macos-x64"
      sha256 "07677e005f964ed3d47e2ded232b2d8b76a872f1fb3e8b955e6c2d15e33a1dcd"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.8/graphmind-cli-linux-x64"
    sha256 "7b84f9c2f3eee588064ab47d888e39e9ef70890abd2834d6fc7a23d44f42e00c"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
