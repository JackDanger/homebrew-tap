class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.17/danger-0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "ced58916c7355efdfe41443678e84813027fd8f90ddb996cbba2195202a99c66"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.17/danger-0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "a5ab5e888afbff3015b0f9e1ad7984206b967c814db22cd66f2db16ef31f7244"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.17/danger-0.1.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4d77e7506d44ac97806d4e9a1dccf8dbe7a957bd73e3541ca592f4aa53703e6"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.17/danger-0.1.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29aef4ff0467fd3f74551f0c63c2d1c0c6b949ae776f1120c9976997202ac0b3"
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
