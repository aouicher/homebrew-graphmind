class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.26"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.26/graphmind-cli-macos-arm64"
      sha256 "68a56883aa8e4bc360516b93b1b15af91e66ebbcf89c69257604df84906536f4"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.26/graphmind-cli-macos-x64"
      sha256 "17a42742fbefe1c4eaf08f24d4e3943c6bf7a7cf80567d69996245e7986cface"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.26/graphmind-cli-linux-x64"
    sha256 "b981723a905719ba3dadc7de0cdc88617703a91ffa2927a030e1173d84bf1517"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
