class Ovim < Formula
  desc "Fast terminal editor with Vim keybindings, Lua, LSP, and AI"
  homepage "https://github.com/ovim-editor/ovim"
  url "https://github.com/ovim-editor/ovim/archive/refs/tags/v1.22.1.tar.gz"
  sha256 "762083590d7ff454bd383f0614bd08b8e74781c302f2a69f4f068378f2ae328d"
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
