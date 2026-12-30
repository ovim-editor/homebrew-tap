class Ovim < Formula
  desc "Fast terminal editor with Vim keybindings, Lua, LSP, and AI"
  homepage "https://github.com/ovim-editor/ovim"
  license "MIT"

  head do
    url "https://github.com/ovim-editor/ovim.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.23.0/ovim-v1.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "54ee9b83c9c6245bfd7783fd89a13727c06bade6580b36c5071993415a25ec14"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.23.0/ovim-v1.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "35d2b163353c94fdf74115cb9f47cf1da7ef96d089161f77847ed431e2763d53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.23.0/ovim-v1.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b87f40ea0014681a33040fa4c8edae9d468b74b127a6d79499d9fcc91497f6dc"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.23.0/ovim-v1.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f72b3297db642537b94aa90c7b8f9f42b5e79f8586a0b28852e566c27e59494a"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "ovim"),
             "--no-default-features", "--features", "lua,vendored", "--bin", "ovim"
    else
      bin.install "ovim"
    end
  end

  test do
    assert_match "Oxidized Vim", shell_output("#{bin}/ovim --help")
  end
end
