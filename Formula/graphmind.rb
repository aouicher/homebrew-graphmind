class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.23/graphmind-cli-macos-arm64"
      sha256 "bf758a6a22166af16965c0906b2b3dee70c6a10ac04175a211ac9f122bcdd49f"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.23/graphmind-cli-macos-x64"
      sha256 "768271975eeba072df7d9c0a4a820838ddbc78046793e6620dd184b5de347e9a"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.23/graphmind-cli-linux-x64"
    sha256 "5a403c28e18f16791bda57223e0ab8d0768a225195f958c3544fcb5886c16815"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
