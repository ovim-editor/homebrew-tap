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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.22.0/ovim-v1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "b704ea0bdff67a7d1f6f3df3997e161cd63d36959101e296b5f1e8b9ea1f69ab"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.22.0/ovim-v1.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "c44c080bddfa66e1f42e415e59beaff84c372af18180f98960e7f315d5d9e8d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.22.0/ovim-v1.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08bec87fbafdc99bc2226ce3ae87c8d08b29923385960d6e50077abe60b42378"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.22.0/ovim-v1.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7952c4019722d649958281b7f875b586b2bc4b99e2893dcc8ffd72bfeb8c42af"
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
