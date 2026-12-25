# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.3.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "52309d6c312508d45a56371b916d668f81d07a9a8019442f5d297029fe430483"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.3.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "f6c22d1556ab2025079e208fc5f9edbe635af1c1bcc86438c6fc842a72ff0462"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.3.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b99ba2361bf2a4dd28dd1b8ae09be7985d3007a350fcaf0f012b4cd41a25517e"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.3.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f42d32fffd5a1f17fcccc1b41f75fb19e7474b0b5e30a7b8054305c952ef3a26"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
