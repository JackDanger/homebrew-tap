class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.2.1/danger-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "4a4ae0df0c7876f96db952fbaecf297e53b4bddd520467fd59d459c91f3e006e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.2.1/danger-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "d3f8523ecc74a08605e6cbb80984bf93b001e67f34b7a1bf949050101219dac2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.2.1/danger-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5be8ac48c17cfbc29857b5442a5ab9fef48beea4cbbec7ace8effc677fa40b36"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.2.1/danger-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21c388bda2274f5df2806de368b98a31608923c562aaa586d47dcf98c2c541ba"
    end
  end

  def install
    bin.install "bin/danger"
    bin.install "bin/danger-go-check" if File.exist?("bin/danger-go-check")
    lib.install "lib/danger"
    generate_completions_from_executable(bin/"danger", "completions")
  end

  def caveats
    <<~EOS
      Run `danger demo` immediately (no Rust toolchain required).

      Custom `.dg` models and Rust builds use `cargo` and `rustc` from PATH
      (such as rustup at https://rustup.rs, or `brew install rust`).
    EOS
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
    doctor = Utils.popen_read(bin/"danger", "doctor", "--json")
    assert_match '"name":"Runtime","status":"ok"', doctor
  end
end
