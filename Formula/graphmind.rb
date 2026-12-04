class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.17"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.17/graphmind-cli-macos-arm64"
      sha256 "2120349bceac645d782c56520ccc5f5a71855f6a1499edcc0cdb8f6019ffe38c"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.17/graphmind-cli-macos-x64"
      sha256 "4f17437c21400b13efe72ec26936b822fe323f2a607ee1a34e4c3bb7ddbcc090"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.17/graphmind-cli-linux-x64"
    sha256 "3bb51c7918c0788544f4afe595897de67a7bf065c19d59a99e1b08e45dfc9d72"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
