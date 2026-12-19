class MysqlMcpServer < Formula
  desc "MCP server that gives AI agents guarded access to MySQL and MariaDB"
  homepage "https://github.com/culinablaz/mysql-mcp-server"
  # The release workflow of culinablaz/mysql-mcp-server moves url and sha256 to each new release.
  url "https://github.com/culinablaz/mysql-mcp-server/releases/download/v0.1.0/mysql-mcp-server-0.1.0.jar"
  sha256 "830290ac881ba1a64bd286e6ce1ca5f62c1fe6b3ce9e0275b9f407b441cc6a79"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    libexec.install "mysql-mcp-server-#{version}.jar" => "mysql-mcp-server.jar"
    # Editors run this launcher by its path in Homebrew's bin folder, which stays the same across upgrades
    # of this formula and of Java. MYSQL_MCP_LAUNCHER tells the setup page to write that path into them.
    (bin/"mysql-mcp-server").write <<~SH
      #!/bin/bash
      export MYSQL_MCP_LAUNCHER="#{HOMEBREW_PREFIX}/bin/mysql-mcp-server"
      exec "#{Formula["openjdk@21"].opt_bin}/java" -Xmx64m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 \\
        -jar "#{opt_libexec}/mysql-mcp-server.jar" "$@"
    SH
  end

  def caveats
    <<~EOS
      Open the setup page to add a connection and add the server to your editors:
        mysql-mcp-server --ui
    EOS
  end

  test do
    assert_equal "mysql-mcp-server #{version}", shell_output("#{bin}/mysql-mcp-server --version").strip
  end
end
