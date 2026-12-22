# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.5.2"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.2/mysql-mcp-server-0.5.2-macos-arm64.tar.gz"
      sha256 "b0058dd8c3c72251a9e253612f52f430ce7aa963a0e2e02770a49eccd478bc58"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.2/mysql-mcp-server-0.5.2-macos-x64.tar.gz"
      sha256 "53a6aa5d26d4915a8940927f852c703a8d70e2e9154af86019b22641eb43f0c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.2/mysql-mcp-server-0.5.2-linux-arm64.tar.gz"
      sha256 "d7274092a5ed992a20bf59431418cfbebbd6edbebb5d3c22ea0ff75aa7b2d103"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.5.2/mysql-mcp-server-0.5.2-linux-x64.tar.gz"
      sha256 "62538d60405ee4c793e3bbf7fb4630402e9274739f5bb1c241aa2dc5ed0d8bbb"
    end
  end

  def install
    libexec.install Dir["*"]
    # Editors run this launcher by its path in Homebrew's bin folder, which stays the same across upgrades.
    # MYSQL_MCP_LAUNCHER tells the setup page to write that path into them.
    (bin/"mysql-mcp-server").write_env_script libexec/"bin/mysql-mcp-server",
      MYSQL_MCP_LAUNCHER: "#{HOMEBREW_PREFIX}/bin/mysql-mcp-server"
  end

  def caveats
    <<~EOS
      Open the setup page to add a connection and add the server to your editors:
        mysql-mcp-server
    EOS
  end

  test do
    assert_equal "mysql-mcp-server #{version}", shell_output("#{bin}/mysql-mcp-server --version").strip
  end
end
