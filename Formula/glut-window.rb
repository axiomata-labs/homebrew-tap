# The window's formula in the tap axiomata-labs/homebrew-tap, written by the release workflow
# (.github/workflows/release.yml) from this template as `glut.rb` is. A formula, not a cask: Homebrew's casks have to be
# notarised by Apple. `brew install axiomata-labs/tap/glut-window`.
class GlutWindow < Formula
  desc "Desktop window of Glut, the coding agent with an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.2"
  # The OFL is that of the fonts inside, Inter and JetBrains Mono.
  license all_of: ["OFL-1.1", { any_of: ["MIT", "Apache-2.0"] }]

  # Both share what they keep in ~/.glut, so they come in one version.
  depends_on "axiomata-labs/tap/glut"

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-window-aarch64-apple-darwin.tar.gz"
      sha256 "38259e4d09bff893083d4242f0992457aa467aee48fa091fe46f7a0af218515b"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-window-x86_64-apple-darwin.tar.gz"
      sha256 "b64fc42e7bf7b87a6c366b3825314fe4b5830594a6d24f39253b4bdbee9717fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-window-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64a398ace3a709455fe580a036a072f32dfac25c8693a46da2a525ded1c10213"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.2/glut-window-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45ccf6ba1f100f925874a87530c0d221ccfb51b93431a51d1c29efc778c5bdf7"
    end
  end

  def install
    if OS.mac?
      prefix.install "Glut.app"
      bin.install_symlink prefix/"Glut.app/Contents/MacOS/glut-gui"
    else
      bin.install "glut-gui"
      id = "com.glut-ai.glut-gui"
      inreplace "#{id}.desktop", "Exec=glut-gui", "Exec=#{opt_bin}/glut-gui"
      (share/"applications").install "#{id}.desktop"
      (share/"icons/hicolor/256x256/apps").install "#{id}.png"
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      Homebrew puts no app of a formula among yours. Once, for Glut among your apps:
        mkdir -p ~/Applications && ln -s #{opt_prefix}/Glut.app ~/Applications
      Where a Glut.app from the install script lies there or in /Applications, move that to the Trash first.
      `glut-gui` in a terminal opens it too.
    EOS
  end

  test do
    assert_predicate bin/"glut-gui", :executable?
  end
end
