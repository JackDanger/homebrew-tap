class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.39/danger-0.1.39-aarch64-apple-darwin.tar.gz"
      sha256 "9a29051f32aa1318a3cc204dbf17a4dec185f24f270c77d86deb67744000590c"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.39/danger-0.1.39-x86_64-apple-darwin.tar.gz"
      sha256 "baaffdbc8649eeef043ec86b26df4b511756bb18bf45d6c6401628c37d90fc56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.39/danger-0.1.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "373e8d4c4855b5a5344120bcde3fd2912e97c14ae106d9f396d1e765e984efc8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.39/danger-0.1.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d6910ad2108b9624aee0114240ea2a24fbbdab777848cb48d8706132de6174d"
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
