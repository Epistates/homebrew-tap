class McpSafariServer < Formula
  desc "Native Safari browser automation via the Model Context Protocol"
  homepage "https://github.com/Epistates/MCPSafari"
  # One universal binary, signed and notarized, serves Apple silicon and Intel.
  url "https://github.com/Epistates/MCPSafari/releases/download/v0.4.3/MCPSafari-Server-universal-apple-darwin"
  sha256 "a0354d09f1d6f47199b31c1681c7d400d4570c835577a8681fe133471c892782"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sonoma

  def install
    bin.install "MCPSafari-Server-universal-apple-darwin" => "mcp-safari"
    (bin/"mcp-safari").chmod 0755
  end

  test do
    require "json"
    require "timeout"

    # Keep the test server's token files out of the real token folder, where a
    # running Safari extension would find it and connect. The server ignores HOME.
    env = { "MCP_SAFARI_TOKEN_ROOT" => testpath.to_s }
    IO.popen(env, [bin/"mcp-safari", "--port", free_port.to_s], "r+") do |server|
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
