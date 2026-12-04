class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.18"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.18/graphmind-cli-macos-arm64"
      sha256 "55f680574f5bb3e97804acb67a770124a56004275752887fd8df7ef10a08020d"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.18/graphmind-cli-macos-x64"
      sha256 "590733830afdadff13afb946e1b4dee01ab8c245bd9f8075f493e6cb9aed3e50"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.18/graphmind-cli-linux-x64"
    sha256 "94d60cb4762c9046a6532713028e32e68efe6bf493913f1c7b65ea4ae195dae2"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
