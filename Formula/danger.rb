class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.3.1/danger-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "40b5a85b0449d8427c66e31bfcb67aa5a1d1e29a71b7d76ffaaf38142ffa92f9"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.3.1/danger-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "237b22b9d735dcb72977a0bce0cbd84c8692e7c9bbeb7eb43e694ad41187f15a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.3.1/danger-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b618d774101ddbcef93a7cc66ebff629bb92d767e823363747b9335f6fb22b8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.3.1/danger-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0d2766c7a56776f888cee6e52226241c0a00d3d9c15db6e01d37ea6b8905f69"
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
