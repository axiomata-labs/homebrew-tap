# The window's formula in the tap axiomata-labs/homebrew-tap, written by the release workflow
# (.github/workflows/release.yml) from this template as `glut.rb` is. A formula, not a cask: Homebrew's casks have to be
# notarised by Apple. `brew install axiomata-labs/tap/glut-window`.
class GlutWindow < Formula
  desc "Desktop window of Glut, the coding agent with an OS sandbox"
  homepage "https://glut-ai.com"
  version "0.6.0"
  # The OFL is that of the fonts inside, Inter and JetBrains Mono.
  license all_of: ["OFL-1.1", { any_of: ["MIT", "Apache-2.0"] }]

  # Both share what they keep in ~/.glut, so they come in one version.
  depends_on "axiomata-labs/tap/glut"

  on_macos do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-window-aarch64-apple-darwin.tar.gz"
      sha256 "ce3057b8bd27b3bc1096893b8582778897a57188a4bf5fd9d70bdbccfaa7e25e"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-window-x86_64-apple-darwin.tar.gz"
      sha256 "cb6a495c7d1cd9cde11b7ad6ce41cae6505a48b4adc1359bc8de68344ee4ef11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-window-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a04e859d0c9ce34b346aa8ac1fa3f3c19d3d6ee06790c55ecf8d1b885582aa79"
    end
    on_intel do
      url "https://github.com/axiomata-labs/glut/releases/download/v0.6.0/glut-window-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7516fdee3d297650fd7b0dcaff92012883bdc77335688a82a90f58d3cb6069c2"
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
