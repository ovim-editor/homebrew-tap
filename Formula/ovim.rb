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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.20.0/ovim-v1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "b4c1f87c3e84fb32435593da27de1ef87c90fad53e716d9a4b18133c9e4018f7"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.20.0/ovim-v1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "03bc8bb6bcf5081b48d6af19c12bb64d0f48f7e3e688791adf13370e9aaafa43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.20.0/ovim-v1.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc85b37550b63a1cbb484b4ac0048cb03a73bd27f7a4193f4676d94c7efde53d"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.20.0/ovim-v1.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93cd38a2737b0d50f46050d6ec66589e0686d34a0a8fe1d4b6c3035b4d1bf9cd"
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
