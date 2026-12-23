# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.1/glut-aarch64-apple-darwin.tar.gz"
      sha256 "1a7b7e082106dadf15cb37862ac9cd64269ee704228058254babc7e47e5354cd"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.1/glut-x86_64-apple-darwin.tar.gz"
      sha256 "896e227d6b59a99bb02405b1b7c09d6ae81b8460e7828183c9125078c5c8ba4b"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.1/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa0b677158b6dacafe82e4685c266cc7931cb805b263c5b4bd2e6d2c92e54dbc"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.1/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7924ba572db1f7aa00b44a60176d07c2cf23d20833d4326f8204dcb32f2ee2c"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
