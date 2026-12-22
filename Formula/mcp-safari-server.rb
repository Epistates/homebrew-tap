class McpSafariServer < Formula
  desc "Native Safari browser automation via the Model Context Protocol"
  homepage "https://github.com/Epistates/MCPSafari"
  # One universal binary, signed and notarized, serves Apple silicon and Intel.
  url "https://github.com/Epistates/MCPSafari/releases/download/v0.6.0/MCPSafari-Server-universal-apple-darwin"
  sha256 "e2f959ee51b8748e9ed30d47cda50480e4652b519a2c0c31458d5740747caca6"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  deprecate! date: "2026-12-15", because: "is included in the mcp-safari cask"

  depends_on macos: :sequoia

  # The mcp-safari cask carries a matching server from 0.5.0 and links it as
  # mcp-safari. This formula keeps its copy out of bin, so upgrading it
  # removes the old link and frees the name for the cask.
  def install
    libexec.install "MCPSafari-Server-universal-apple-darwin" => "mcp-safari"
    (libexec/"mcp-safari").chmod 0755
  end

  def caveats
    <<~EOS
      The mcp-safari cask now includes the server. Install or upgrade it with
        brew upgrade --cask epistates/tap/mcp-safari
      then remove this formula with
        brew uninstall mcp-safari-server
    EOS
  end

  test do
    require "json"
    require "timeout"

    # Keep the test server's token files out of the real token folder, where a
    # running Safari extension would find it and connect. The server ignores HOME.
    env = { "MCP_SAFARI_TOKEN_ROOT" => testpath.to_s }
    IO.popen(env, [libexec/"mcp-safari", "--port", free_port.to_s], "r+") do |server|
      request = {
        jsonrpc: "2.0", id: 1, method: "initialize",
        params: { protocolVersion: "2025-11-25", capabilities: {},
                  clientInfo: { name: "homebrew-test", version: "1.0" } }
      }
      server.puts JSON.generate(request)
      server.flush
      response = Timeout.timeout(15) { JSON.parse(server.readline) }
      assert_equal "mcp-safari", response.dig("result", "serverInfo", "name")
    ensure
      begin
        Process.kill("TERM", server.pid)
      rescue Errno::ESRCH
        nil
      end
    end
  end
end
