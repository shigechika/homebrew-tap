class GwsMcp < Formula
  desc "Google Workspace CLI with MCP server support"
  homepage "https://github.com/shigechika/gws-mcp"
  version "0.22.5-mcp.42"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.42/gws-mcp-0.22.5-mcp.42-macos-arm64.tar.gz"
      sha256 "54076764dbdb5d447353d0fc62ec1d2d1b865edbf4305821c07233cf66a40979"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.42/gws-mcp-0.22.5-mcp.42-macos-amd64.tar.gz"
      sha256 "c6aeeee4fd2e0db4cc6e2d0d87fd71a2e5235136c4f3dae79d10dc4b195ef103"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.42/gws-mcp-0.22.5-mcp.42-linux-arm64.tar.gz"
      sha256 "f5d12e2db3987d86a7dfd7165b8973f84024c25e8d72f62ec3647cd53a7d3c75"
    end
    on_intel do
      url "https://github.com/shigechika/gws-mcp/releases/download/fork%2Fv0.22.5-mcp.42/gws-mcp-0.22.5-mcp.42-linux-amd64.tar.gz"
      sha256 "1361822a35687626402ea8fa7b259271283edc766471c4c62520b80da9e5a7fd"
    end
  end

  def install
    bin.install "gws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gws --version")
  end
end
