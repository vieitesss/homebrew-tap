class LadybirdVim < Formula
  desc "Vimium-style keyboard control for Ladybird's terminal mode"
  homepage "https://github.com/vieitesss/ladybird-vim"
  url "https://github.com/vieitesss/ladybird-vim/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "eabec8ec86d2b10a8c2d8deda6b9c19d30c3af10ebb302f8f86aa07430720fae"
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
