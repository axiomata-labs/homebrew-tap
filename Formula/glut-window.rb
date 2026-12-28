# The window's formula in the tap axiomata-labs/homebrew-tap, written by the release workflow
# (.github/workflows/release.yml) from this template as `glut.rb` is. A formula, not a cask: Homebrew's casks have to be
# notarised by Apple. `brew install axiomata-labs/tap/glut-window`.
class GlutWindow < Formula
  desc "Desktop window of Glut, the coding agent with an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.1"
  # The OFL is that of the fonts inside, Inter and JetBrains Mono.
  license all_of: ["OFL-1.1", { any_of: ["MIT", "Apache-2.0"] }]

  # Both share what they keep in ~/.glut, so they come in one version.
  depends_on "axiomata-labs/tap/glut"

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-window-aarch64-apple-darwin.tar.gz"
      sha256 "1b2913a31bd2162938125c7d731d2fa597198cf18b6570e20a4489b877af8ee6"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-window-x86_64-apple-darwin.tar.gz"
      sha256 "0d0dcde8a2a34b620c16765e9667804b90b12f5ff3ab7a1e92ac2474f25d1364"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-window-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30821264b705ca2d876469609dd8c4befdb0b785a734ed0de22cf12798b64f00"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.1/glut-window-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d8e51f516e1e4d2421cdfcbb6123276c41ea56ac35d17eb36be42d76aba9887"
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
