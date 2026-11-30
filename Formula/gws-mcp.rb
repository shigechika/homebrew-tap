class GwsMcp < Formula
  desc "Google Workspace CLI with MCP server support"
  homepage "https://github.com/shigechika/gws-mcp"
  version "0.22.5-mcp.41"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.41/gws-mcp-0.22.5-mcp.41-macos-arm64.tar.gz"
      sha256 "59238636557a7c324d454a3a31175c2c03932341d4cfb49d526d160239571c1e"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.41/gws-mcp-0.22.5-mcp.41-macos-amd64.tar.gz"
      sha256 "04b582edca180d7fdcd22c117abe159ff89a8c909975a9f5cde1a4e9343bfd71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.41/gws-mcp-0.22.5-mcp.41-linux-arm64.tar.gz"
      sha256 "d7647799576938951ba5cc50f59db9e3da11943508f4824d399be8ccb29b549d"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.41/gws-mcp-0.22.5-mcp.41-linux-amd64.tar.gz"
      sha256 "49fabe10028a30b8d363609911f6468b04d36b8a8d5c7ba05048cee3d31f5828"
    end
  end

  def install
    bin.install "gws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gws --version")
  end
end
