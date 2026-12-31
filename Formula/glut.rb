# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.7.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "8e7b9d9ade9df196949f2e0079f19a53db1571d2822023950c287da75ceba6ed"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.7.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "95e31ac5a6597ad2b48782f41dbf8828bb4a53c2220680b518877605f685e6d9"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.7.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49729939416c1b06e129e20f18558456b080eb664428895d931031b1b7ddfb60"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.7.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c3c04ddd3a7c78fcd17fb5e0015550cbaac98adc2e518402aaaf0a705c12565"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
