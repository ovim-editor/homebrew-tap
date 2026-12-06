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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.12.0/ovim-v1.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "47f7b33227a5163bb32f5dfec41bf5d01414cf6d6cb5e43190f9050bfb5a4cd5"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.12.0/ovim-v1.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "69be6e1c7574d3db643e921ff7d0940778a3504f5a58bfd353f03a570e79b5e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.12.0/ovim-v1.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4ef74554d3432685570d1ff4a754bd5dd317c717c94089031ee726fa2a817e1"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.12.0/ovim-v1.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83ab1457a4b2791ef674a074e185d3994ea01b2ac6dba591e0376acdc11438f5"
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
