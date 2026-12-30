class Ovim < Formula
  desc "Fast terminal editor with Vim keybindings, Lua, LSP, and AI"
  homepage "https://github.com/ovim-editor/ovim"
  url "https://github.com/ovim-editor/ovim/archive/refs/tags/v1.23.0.tar.gz"
  sha256 "9c2b9c12ce436d33e31d1924e81d534a2724183d7833b0f561fd81ed222150a6"
  license "MIT"
  head "https://github.com/ovim-editor/ovim.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "ovim"),
           "--no-default-features", "--features", "lua,vendored", "--bin", "ovim"
  end

  test do
    assert_match "Oxidized Vim", shell_output("#{bin}/ovim --help")
  end
end
