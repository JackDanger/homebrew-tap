class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.26/danger-0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "ed3c95ab5b71fee6fb62fe78c092ae5bddc4d43c8a872abf85da20ecff6478e5"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.26/danger-0.1.26-x86_64-apple-darwin.tar.gz"
      sha256 "7ad3f2da7a41af27c92bca48d8f613ff2e00d8f9f1d424e8e4fb2a946efb815f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.26/danger-0.1.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e84d55c409afdc269227928d9c1fc7eb276809b1fa283cbf2f8695b15764dd7c"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.26/danger-0.1.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b0b651fe88e3d1e1a16cbc11183ca300c1c98017b17d95556dfad44f8bc3e2a"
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
