# Written by the release workflow of culinablaz/mysql-mcp-server from src/bundle/homebrew/mysql-mcp-server.rb
# in that repository. Change it there: an edit made here is overwritten by the next release.
class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  version "0.4.1"
  license "Apache-2.0"

  # Each bundle carries its own Java runtime, so the formula depends on nothing.
  on_macos do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.1/mysql-mcp-server-0.4.1-macos-arm64.tar.gz"
      sha256 "75b9b6d2d33b15e225db06d3154de3883608eba4e9bb38b4361417161c5ee225"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.1/mysql-mcp-server-0.4.1-macos-x64.tar.gz"
      sha256 "1d0db4ff60f3aa4149bfa4f28fc6ba1d4ab311dbca98e6b6ae7339ec23adc559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.1/mysql-mcp-server-0.4.1-linux-arm64.tar.gz"
      sha256 "899517050112f82ea87990db3b506a099bb144431d16086cfaad90baffc5a5cf"
    end
    on_intel do
      url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.4.1/mysql-mcp-server-0.4.1-linux-x64.tar.gz"
      sha256 "ef9e4873fa2ca614cc8cc00a40389bdc1719131a34bb5f79f9c5267571737f42"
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
