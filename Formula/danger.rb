class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.13/danger-0.1.13-aarch64-apple-darwin.tar.gz"
      sha256 "cb119b090954fb20f3534c151f769c175848cad6a0f0c274521f2e0d29b43af5"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.13/danger-0.1.13-x86_64-apple-darwin.tar.gz"
      sha256 "e1454e7cca2000147b1446404fe8e609109d1ac3d224f0ea6b3278025dc87d38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.13/danger-0.1.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53e4bc53d49d5b6a8989110cc3601fde3ebc65e8f60ab2278920f61d70a7fd35"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.13/danger-0.1.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0da3a6d26bd2b57e9bf66ca6ef710e3560f84195831e09f10abcd7e756eae955"
    end
  end

  depends_on "rust"

  def install
    bin.install "bin/danger"
    lib.install "lib/danger"
    generate_completions_from_executable(bin/"danger", "completions")
  end

  test do
    assert_path_exists bash_completion/"danger"
    assert_path_exists zsh_completion/"_danger"
    assert_path_exists fish_completion/"danger.fish"
    assert_match version.to_s, shell_output("#{bin}/danger --version")
    assert_match "Usage: danger build", shell_output("#{bin}/danger build --help")
    assert_match "nothing_lost", shell_output("#{bin}/danger demo --source")
    assert_match "The atomic counter passed", shell_output("#{bin}/danger demo")
    assert_match "counter", shell_output("#{bin}/danger example")
  end
end
