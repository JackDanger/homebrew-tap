class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.10/danger-0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "31411ad7d9c4802566804dad44783e886fd8569fd4fe5e2c60bafc484e77e136"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.10/danger-0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "b3381690697a698f2e4c383d93d2825b8074e15c771af314afaec9a82e9ebb50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.10/danger-0.1.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdf64479c79b8d3244b4780ed8c51a01b4ca33bb4348437d5c6a778a87b4299e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.10/danger-0.1.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31309fd57b26c327c57c07c8e4c0db1568e7d3be34dbd5c8a1cebf68d3205dc3"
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
