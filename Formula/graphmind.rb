class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.16"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.16/graphmind-cli-macos-arm64"
      sha256 "597f213f2981ec0c193322083ae4be79a23ee3498c014b0368d9bedcd1684ee5"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.16/graphmind-cli-macos-x64"
      sha256 "bb0156987fcecd9e2330966c74989e0a01d59576051f9136031416993e8d82d7"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.16/graphmind-cli-linux-x64"
    sha256 "1531d751bcbefd284614d33f0642b1aae48295290806f6ba393e68e78795021a"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
