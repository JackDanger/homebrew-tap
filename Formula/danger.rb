class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.9/danger-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "c025dd895647223931215e36e553e05d16b24df14a2cf905cfe55f7234444e06"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.9/danger-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "a12cc2744522e4887b027fd4508cbee1a256432dc84f44990b1d6fa7cc350bfe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.9/danger-0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ca2e2f7630ac272347fff052d2662d538dbb47be96ee541ca0d76387d0851e3"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.9/danger-0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cb6dd9d67cd2cfcfdef5a9f31598f407dba36eae9403701f70596483fd10aef"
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
