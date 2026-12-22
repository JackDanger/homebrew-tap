class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.27/danger-0.1.27-aarch64-apple-darwin.tar.gz"
      sha256 "ad9f9122a1587b6b16350f435e93ea41fc5b6a6253c9615d24eb24b330239e52"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.27/danger-0.1.27-x86_64-apple-darwin.tar.gz"
      sha256 "257de0f66563cdc37350168fe085f85b36635e29fbb5349ef660eb01cbd3381e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.27/danger-0.1.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19c6c647337bb1f0f70ef868a18cd75cbc980cfa2b0bd683967f39e30aae601a"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.27/danger-0.1.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "948a0a8973ae2475a2c4301cfebfcfe1fb0e692312d569b323c558c67a01d7ee"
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
