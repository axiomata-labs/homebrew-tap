# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "d46796f66f1240aadf3e29704c7b825544703ff9b9e2bd429473627c15581f09"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "edac4e54cb595ffcc1d6e59ac4b088042a33c03d0a25a75f534b2e74ca360fc0"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c9ac182043ea91f0082fbc5a8c99275093d33fe1e947b7e110d494afffb72e7"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.2.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e9ef4eb798a92963b7629d2a1674aefd05c520e729efd2e2baa19c72f6b451c"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
