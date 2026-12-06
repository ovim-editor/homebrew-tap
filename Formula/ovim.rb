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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.13.0/ovim-v1.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "39d4ff86b32090f71a186936c921efef2effc675fd83e2403962e392c0922cf4"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.13.0/ovim-v1.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c6e6ab5b7494eb84f34aa9652a270fa1792d83edf89a140494a3d1f1a0150a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.13.0/ovim-v1.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c99a0a5132b74993398955a0f0b1fdff088bfdd68052782e91495e483f892468"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.13.0/ovim-v1.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "512341c7f6deb886c9840d02190c0929b6f9446e49e1a582de47f615fece5dc4"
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
