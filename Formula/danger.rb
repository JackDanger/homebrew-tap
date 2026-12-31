class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.40/danger-0.1.40-aarch64-apple-darwin.tar.gz"
      sha256 "46918b2d5afd5f90073372be75589567ffea91494943347d535a518f41c39eb2"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.40/danger-0.1.40-x86_64-apple-darwin.tar.gz"
      sha256 "93172264a8ae8bc22a83875ac3ed89c6c6c9c705047f2fb4605f20b5dcf83e04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.40/danger-0.1.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fc873499c77eb603e97c2902988b4ddd3d8dfa455cd5bc6d8dd9a642397b955"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.40/danger-0.1.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5abefcea95d029740aaca8d20a0c3544c74fe554499d6f2667483bf416b5895f"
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
