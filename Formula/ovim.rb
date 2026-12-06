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
      url "https://github.com/ovim-editor/ovim/releases/download/v1.14.0/ovim-v1.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "4f4651d36ec29bb4b79d9fa4722947cf75afb35d9feac50ece4cee34bbf22392"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.14.0/ovim-v1.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "4055b26291ccc5f894ae0d4264013c977ad5f128c525511c528262c59b29c867"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ovim-editor/ovim/releases/download/v1.14.0/ovim-v1.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5418f5a6bd61a22eba11f9afa3547a79e9d98aa7094534e255dadc3b4ea1b1f3"
    else
      url "https://github.com/ovim-editor/ovim/releases/download/v1.14.0/ovim-v1.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "794077c45ce5806bd3ce59b3958087b95c5c57b4626a8a350cdbdc24ff4114cb"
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
