# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-aarch64-apple-darwin.tar.gz"
      sha256 "2af1a6bc3f95c5d1c721f8fe18ae10fc7f0e12930c5ab0fceea15cdbfc9aac3c"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-x86_64-apple-darwin.tar.gz"
      sha256 "bac7700ef41fe8c1f82676ce5df7518fecaf03240a7aa1ec5c12443054db810c"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "935c98f8bff89747d44350a2195cf956d6396d526fe8c88d1d861d6834e5d9ca"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d33d43d3c617d5e8b4ca7d2e777d4fb9b6aada28f2acd2fb0c1141d92bc14d0"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
