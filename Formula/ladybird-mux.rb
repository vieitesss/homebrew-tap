class LadybirdMux < Formula
  include Language::Python::Shebang

  desc "Run Ladybird in the terminal with a config file and Vimium-style keys"
  homepage "https://github.com/vieitesss/ladybird-mux"
  url "https://github.com/vieitesss/ladybird-mux/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ef28757dc16a5a40125e1db3dd13892ba26d2903de4e7781394c00e3a09d4d40"
  license "MIT"

  depends_on "python@3.15"

  def install
    libexec.install "ladybird-mux", "vimium.js", "rex"
    rewrite_shebang detected_python_shebang, libexec/"ladybird-mux"
    bin.install_symlink libexec/"ladybird-mux"
  end

  test do
    with_env(LADYBIRD: "/bin/echo", XDG_CONFIG_HOME: testpath) do
      assert_equal "--headless=terminal https://example.com",
                   shell_output("#{bin}/ladybird-mux https://example.com").strip
    end
  end
end
