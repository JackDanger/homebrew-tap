class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.7/danger-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "c0e257eee3aade5fe401197780e296f98c11a09cf5cce7cf789d4551c4a5603f"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.7/danger-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "ca068891ca00da65042d81e413b2fa576dd57d14127d2645cdc211254eb2ddf3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.7/danger-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31b462827faeb170b1b980e92e9d4ead725a5295f38f60553844837c225d57a4"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.7/danger-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe1e6b6b73944d6bb0eb34228c1be7a55ae8d6cc4a6acea0636de193fa29c1d8"
    end
  end

  depends_on "rust"

  def install
    bin.install "bin/danger"
    lib.install "lib/danger"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/danger --version")
    assert_match "The atomic counter passed", shell_output("#{bin}/danger demo")
  end
end
