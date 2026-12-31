class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.2.0/danger-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ae405e8ecba02d073fcbbc4f386b25884be4c6f2a82de100358e4c988dcbadb"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.2.0/danger-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "289ea4c0b0cd0582f836417f278bd7e44f4c43da71b2c15a72233633acce8752"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.2.0/danger-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69399c16ed21b0d5d9f67ff6960915969934c2a9aee5ff5403c2f0d3cc9b6871"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.2.0/danger-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bcab6c8f975d6e7463998cacabc42910a4283494188f3afa4cfcca872915467"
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
