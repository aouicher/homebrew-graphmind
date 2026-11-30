class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.13/graphmind-cli-macos-arm64"
      sha256 "02abc3f5ad480a19ff8f155877a54a571e69259bf550b3852e23ff8d42435dcb"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.13/graphmind-cli-macos-x64"
      sha256 "acc6ee254eac45dd4f15e5c17d217248dc60da707ce28a60ddabcddc7970338b"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.13/graphmind-cli-linux-x64"
    sha256 "bbbf22d073e26f85887c5ddcc92429952bb5ddd6acf70487acaa16e1989715b9"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
