class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.14/danger-0.1.14-aarch64-apple-darwin.tar.gz"
      sha256 "dc9cf10d2c716c8ace3f0b168ffe85e6dac1a17c171d419910b17d4dd73193a8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.14/danger-0.1.14-x86_64-apple-darwin.tar.gz"
      sha256 "4ffd31efb930fdfcd42c595c21de206676b81d24ce1fd03e49b7524864eeddbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.14/danger-0.1.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "713b58805843778f47693f7f10aea767892076c2471cfd6e570265f4be1d34f8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.14/danger-0.1.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "546ef08780e51fbe7ae6fcda703bcb49948fca0df15474b8ecaf875ecef9c7d8"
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
