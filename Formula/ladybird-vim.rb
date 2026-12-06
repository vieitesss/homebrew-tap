class LadybirdVim < Formula
  desc "Vimium-style keyboard control for Ladybird's terminal mode"
  homepage "https://github.com/vieitesss/ladybird-vim"
  url "https://github.com/vieitesss/ladybird-vim/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6056d22eeb981265cade37b96b165f5abbda7c7d0ba998174389d6e10515d62a"
  license "MIT"

  def install
    libexec.install "ladybird-vim", "vimium.js"
    bin.install_symlink libexec/"ladybird-vim"
  end

  test do
    # Stand in for Ladybird; the launcher still has to find vimium.js through the symlink.
    with_env(LADYBIRD: "/usr/bin/true") do
      system bin/"ladybird-vim"
    end
  end
end
