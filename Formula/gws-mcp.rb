class GwsMcp < Formula
  desc "Google Workspace CLI with MCP server support"
  homepage "https://github.com/shigechika/gws-mcp"
  version "0.22.5-mcp.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.39/gws-mcp-0.22.5-mcp.39-macos-arm64.tar.gz"
      sha256 "f4dee3cd2a4f6c80d16d63578a13c5232b744094eee7ff742c0b634818b9f313"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.39/gws-mcp-0.22.5-mcp.39-macos-amd64.tar.gz"
      sha256 "bd98f1f3b149f137469a92b74c2e47e231d89252049b0681083b86e26b4b05cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.39/gws-mcp-0.22.5-mcp.39-linux-arm64.tar.gz"
      sha256 "3d358aa0a3ee51ec197f12ba2dbd89de2130fcb6565e4da0a14f23e9dcd89083"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.39/gws-mcp-0.22.5-mcp.39-linux-amd64.tar.gz"
      sha256 "691b96221a7083614cc1428479071415a385069a07801ec6941ca88a6084ce76"
    end
  end

  def install
    bin.install "gws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gws --version")
  end
end
