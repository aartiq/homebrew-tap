class Nowaikit < Formula
  desc "The Most Comprehensive ServiceNow AI Toolkit — 400+ MCP tools"
  homepage "https://github.com/aartiq/nowaikit"
  url "https://registry.npmjs.org/nowaikit/-/nowaikit-3.0.0.tgz"
  sha256 "865d0345da337c54b4f1e03c2ee8e741c3c85e5cf9eb6941c7397b6168b9271a"
  license "MIT"

  depends_on "node@20"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "3.0.0", shell_output("#{bin}/nowaikit --version")
  end
end
