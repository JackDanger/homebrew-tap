class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.23/danger-0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "ef465ac876f7af902c568c2c0a08af73830df4ce033f2a947afeea37cc7a7cad"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.23/danger-0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "5773bcdb6dc090a055b08b775ee5330a0d965ecd2e88759b4c8009253a9efae4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.23/danger-0.1.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5531694670f8afdfea50df4131a62ce98c31427e55e46f58894238aa6bc81aa2"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.23/danger-0.1.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dc21032ded5e2ad6a113c717084ec79d15dfc3cc9a3255f115ad3464a29f019"
    end
  end

  def install
    bin.install "bin/danger"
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
