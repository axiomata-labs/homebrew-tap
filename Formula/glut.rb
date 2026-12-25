# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.4.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "3888a048db4efcea094f109d3eef3e3a8256c8e2ccd8b37a701d3ff9d5a058a2"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.4.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "39b52acf6dc9df9fcc872e8455ff9a6b9d5d7014bc34aafc9430995c684013f0"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.4.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ae709601a7ba928691b96d2a93a7bff649fe275f9b2e2144480fc7b41b71c67"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.4.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50aab3a0e82a8b9ca2938ec12cd9657035eed244196a2d202f33954f0c229e69"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
