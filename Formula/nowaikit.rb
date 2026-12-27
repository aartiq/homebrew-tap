class Nowaikit < Formula
  desc "AI toolkit for ServiceNow: MCP server, AI skills and CLI"
  homepage "https://nowaikit.com"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-5.5.1.tgz"
  sha256 "0dfc9e721525d96acb0a7bf7a40a9f146692681e606334b637fa13e5d6127c86"
  license "Elastic-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "5.5.1", shell_output("#{bin}/nowaikit --version")
  end
end
