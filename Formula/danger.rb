class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.8/danger-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "bf9d8f646370e53111ef49c5c52fa40f757cdb42dfd414c179e5b4553efbb05d"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.8/danger-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "f6ead1c0477d2e791187d1bed977e87a514a4d556652fd944ce841649afc23cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.8/danger-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4f2e25eb1ad059b82e1f473e3b19451ca9a045a1132f6171defa34b4809b6fa"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.8/danger-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9776ebd3bcb88d8b2d587070527c433a817a0d720077b1c73b9fc4f5c5d9f6fb"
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
