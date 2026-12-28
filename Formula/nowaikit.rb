class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.7.0.tgz"
  sha256 "3a4c6a5ad61756f26156ed32521eb71b40d8fd72dcd37ed79b6eb09e7fc7800d"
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
