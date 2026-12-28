class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.7.0.tgz"
  sha256 "c8d3eae160a892e32837db3dcae515e843e5383fef52b8141940c8bcf8b6d59f"
  license "Elastic-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.7.0", shell_output("#{bin}/nowaikit --version")
  end
end
