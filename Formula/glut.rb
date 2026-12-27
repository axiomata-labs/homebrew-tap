# The formula of the tap axiomata-labs/homebrew-tap, written by the release workflow (.github/workflows/release.yml)
# from this template: the version and the checksums of the release's own archives.
# `brew install axiomata-labs/tap/glut`.
class Glut < Formula
  desc "Coding agent for the terminal that runs every command in an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.5.0/glut-aarch64-apple-darwin.tar.gz"
      sha256 "a6e6242a2b6a02b4d6e79e2243c10692b5d0de67a5c248c0eaffb690b8a7586d"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.5.0/glut-x86_64-apple-darwin.tar.gz"
      sha256 "bce72da4dfd293db4c5127ece71875ba01a61ceb8cd29e29a758fe270a408eef"
    end
  end

  on_linux do
    # Glut's sandbox on Linux: bubblewrap and unprivileged user namespaces.
    depends_on "bubblewrap"

    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.5.0/glut-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4c5fac706b85f90f956422bff60c0123972d29fec6e29104f81c7baf88202a2"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.5.0/glut-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eed7568424378bf7ed9bcf7fc642c142c1bb12801f61542333935c835252a624"
    end
  end

  def install
    bin.install "glut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glut --version")
  end
end
