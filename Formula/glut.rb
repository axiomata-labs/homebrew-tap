# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "b96841b800be4945d9ec92d8a217cdfc71d735b2b75647791b3e335d2a272c18"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "df1747fb4aa641c03de36292918058779db5e1ed9a80df106255f037b58a73eb"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca95cfebd8006a857eea243ad4f18c4fc0f8bf98c64819f987a2425b6c7ffe7f"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "76414fa4a4aae993d087b03ec7c43e702941b8a9836f049fcdfa09b4e56f0af9"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
