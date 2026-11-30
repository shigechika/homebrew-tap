class GwsMcp < Formula
  desc "Google Workspace CLI with MCP server support"
  homepage "https://github.com/shigechika/gws-mcp"
  version "0.22.5-mcp.40"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.40/gws-mcp-0.22.5-mcp.40-macos-arm64.tar.gz"
      sha256 "cd23a66ff0e724dc40246290f1f1085b01d9876e5682134001e4bad067a182f4"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.40/gws-mcp-0.22.5-mcp.40-macos-amd64.tar.gz"
      sha256 "102f1c4dcdb73d9d7e5949273d70ee95027b6642b8895cad18cdd7aadc147cb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.40/gws-mcp-0.22.5-mcp.40-linux-arm64.tar.gz"
      sha256 "5a24802d4d2e5e056515cd9eff20e77316edef196871c2e10df52cd3cdf3eb43"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.40/gws-mcp-0.22.5-mcp.40-linux-amd64.tar.gz"
      sha256 "897e181166404bae40ae9f84d6b3e7726870b71a75dacef62d835913b84e9f31"
    end
  end

  def install
    bin.install "gws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gws --version")
  end
end
