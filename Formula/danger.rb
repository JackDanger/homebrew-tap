class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.19/danger-0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "31f32464a918888f0a1933d31b9c801201132e7cf4df38043700d856fe8bb77e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.19/danger-0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "48d527bc2c04d8d67845f266a0a25a303e026224c29e0b94727b19d466334777"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.19/danger-0.1.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11893eea054517ece8f507e308c66a6ed16d824960aec2b9f440bd565ca513a8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.19/danger-0.1.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "775d8b13c4cdb12b55aeee74f855ef6168d8ae9e95252a681f668647b9ad744b"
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
