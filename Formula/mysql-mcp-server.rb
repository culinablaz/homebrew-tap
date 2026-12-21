# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.3.0"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.3.0/mysql-mcp-server-0.3.0-macos-arm64.tar.gz"
      sha256 "09c2392e4707026c600a84afbc8943e2cb2b99ade2c50857a87ccf131f546552"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.3.0/mysql-mcp-server-0.3.0-macos-x64.tar.gz"
      sha256 "9f7824745754d9fdb31a24a37f72a1fbabb9ac8e9ef71462764423d0189a457f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.3.0/mysql-mcp-server-0.3.0-linux-arm64.tar.gz"
      sha256 "31629375899661cb45b30e73578a836e31e2c2c45d336ef793c0bc44fbbbc4df"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.3.0/mysql-mcp-server-0.3.0-linux-x64.tar.gz"
      sha256 "f9ec756e3a29d1d8ae752473f8fe3d7adc4c61267b4b5c3bd5a2f8399e44c727"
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
