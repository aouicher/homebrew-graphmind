class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.25/graphmind-cli-macos-arm64"
      sha256 "3bcca9b99c79e3562c96350547937311b63f9ef7098a47bb00c69e0a7ab96a62"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.25/graphmind-cli-macos-x64"
      sha256 "cae8a99eb12dd979db88c1977dc043b3fbc604717e534f96c6125a29e57e2940"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.25/graphmind-cli-linux-x64"
    sha256 "18ef25ffb49482a43683a5e9474c89d89cbf5c19a1eefe177a33b15e313ef40a"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
