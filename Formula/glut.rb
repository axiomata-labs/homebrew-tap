# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-aarch64-apple-darwin.tar.gz"
      sha256 "3199d87f1a0b772f1b6f16f041614107ee0efbb7715cbfdc1103c9a988278916"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-x86_64-apple-darwin.tar.gz"
      sha256 "ce6195ce5db20100cd60cd37b375a3db0a0754517fdef23a055c55aa27ff0a66"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b52cad84f000a773e93914f3d5ec85f30b813dba21585a61a19d980a2879763"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9806cedc8fe19f81a7e485554c744b3a2b4ec3061eeb7f8bb27d236ac4554b7b"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
