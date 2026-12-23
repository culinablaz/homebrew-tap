# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.7.0"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.7.0/mysql-mcp-server-0.7.0-macos-arm64.tar.gz"
      sha256 "d3be00d8c59e0aa1d338ca4f94f13f8c93702198ac58aec6733ba9f3192ea07d"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.7.0/mysql-mcp-server-0.7.0-macos-x64.tar.gz"
      sha256 "236cc9c23cd4fcc61782af1d499da67316a00201ecdff7964c3d271cea8e5c0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.7.0/mysql-mcp-server-0.7.0-linux-arm64.tar.gz"
      sha256 "7b20286c1b141d49d87d898b15bfba2099347ddd4bb2b3fc6f10f1110dd5c35b"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.7.0/mysql-mcp-server-0.7.0-linux-x64.tar.gz"
      sha256 "10eff29024b6f562093f4acab54c101dae46eaf83e54160b00f5a55be13e8d0d"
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
