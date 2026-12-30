class Vertaa < Formula
  desc "VertaaUX CLI — UX, accessibility, and conversion audits from the terminal"
  homepage "https://vertaaux.ai"
  url "https://registry.npmjs.org/@vertaaux/cli/-/cli-0.9.0.tgz"
  sha256 "338d87057610cc711503443fab5cb9e153cf1492beddd4caf0c3dffe8ea5d261"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/vertaa"]
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/vertaa --version")
  end
end
