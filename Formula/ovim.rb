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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.11.0/ovim-v1.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "29f4fd6a9dd4f283b7aa99e0f91c24a5a7e7010afbaeb81d81662805b6923b72"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.11.0/ovim-v1.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f033efa028d6224ab28c2a7e15386dfb899f6126691adcd102b0e18a5d56b9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.11.0/ovim-v1.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71a3a84908d8b78fdfa52ec8d87171fa813a2d3e1130a09f8db0598899f176e0"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.11.0/ovim-v1.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88e670b154023010ca534d117c617a86d1d8847c883f59d2a6c9c652e9411f48"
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
