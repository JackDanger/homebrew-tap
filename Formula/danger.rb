class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.15/danger-0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "2e65e9ba2782116800d1dc91a5a3fc2843f7fd12f28d9cfb7a488a3d1aaa74ad"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.15/danger-0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "e48be9f3108967e77b737884692f3f841b202da95ad30737b306864b2515b134"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.15/danger-0.1.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5662c0c6e2c7c358aa7b15849e4a23712ef11b37ba035bd2f30b1f8aac658e3"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.15/danger-0.1.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81ec3ba209e32e73356245e81aad766e9dd5b9497477c8e77f5589f0722c18c6"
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
