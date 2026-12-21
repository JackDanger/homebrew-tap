class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.18/danger-0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "d2c7b62f08e4a5e4ae2461d05946b6c3fd8d51027f6840c52a32e8959b940c7e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.18/danger-0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "bafcbcc02d0b8ab725629d66e19c1a1228df66128c94bbfb614aeab749ccf29f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.18/danger-0.1.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c21aed49c1c78d7486a96e54cf4b19c3bffdc6e3d289c8bf1f0587b228f1b03f"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.18/danger-0.1.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fe60830ed3f8da950895c3e1cbfaeed9413c715345683409019eb9da8f49f05"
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
