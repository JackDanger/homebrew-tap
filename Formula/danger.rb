class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.11/danger-0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "f716cd88a3ea4270e7567cf611b1148dccaab7d8c8ee1cda8a35195123bb926f"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.11/danger-0.1.11-x86_64-apple-darwin.tar.gz"
      sha256 "2833e1a03fa8d8f386556874395e3e342c7daa1c8c72ae2da9b32675f9acba52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.11/danger-0.1.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a93197bde4c28b7421ddd839456081a851047b6f75c7f6e7281b3b0924430cc"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.11/danger-0.1.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b539f33079d8fcd9014e9d08ac4c462df6d15445a2575b46dcffd825506e82c7"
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
