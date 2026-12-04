class Graphmind < Formula
  desc "Local-first code intelligence CLI with MCP server"
  homepage "https://github.com/aouicher/graphmind"
  license "MIT"
  version "0.3.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.22/graphmind-cli-macos-arm64"
      sha256 "2154b1fd201340d77ea6bb6e80d6e797f2f08218fe7a1221d0c99129aaaeae4e"
    else
      url "https://github.com/aouicher/graphmind/releases/download/v0.3.22/graphmind-cli-macos-x64"
      sha256 "8ff04d0efc0903fcf029467229aa40fdab36a709160f391f658c0247cb27410f"
    end
  end

  on_linux do
    url "https://github.com/aouicher/graphmind/releases/download/v0.3.22/graphmind-cli-linux-x64"
    sha256 "25b31d1b125e82e86f550bc8f8cec5c6d1e4d170c424eae8a9e69ba43161c412"
  end

  def install
    binary = Dir["graphmind-*"].first || "graphmind"
    bin.install binary => "graphmind"
  end

  test do
    assert_match "graphmind", shell_output("#{bin}/graphmind --help")
  end
end
