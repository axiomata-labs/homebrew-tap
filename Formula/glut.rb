# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.2/glut-aarch64-apple-darwin.tar.gz"
      sha256 "aae355509c832b136b749301f77a356288615ce2c71af856f2ecbc2f8a0b3e31"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.2/glut-x86_64-apple-darwin.tar.gz"
      sha256 "4bdcd22d63471511508cabd94153b1e21fcb7402e9db2f397e5a331dd661deb6"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.2/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b73cb5dc0930a1e607d8dfc0b46d7079d2499aefb6cc799af75b2d23d28de0c"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.2/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "252d09b200da4df9b01d24940a06751367209c6487c30650068721eaaee2a793"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
