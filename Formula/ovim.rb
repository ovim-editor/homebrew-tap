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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.21.0/ovim-v1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "e2873b9a4abdc3ec979650456af4e8258db4b7c399375d680755eee7a97b2d0c"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.21.0/ovim-v1.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "32ac507c9ce9ec41315899d9295be17c797420f70c8ea8dd3170e6164b86eddb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.21.0/ovim-v1.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1170d6fd4623a45b50a458feabf7ac557ff0a8375a294472ebf49f9af82c6cd0"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.21.0/ovim-v1.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba86648a4ce32f99ce2a39c8b8144fdd1dca4b8ab65e76c224ab3c535575f7bb"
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
