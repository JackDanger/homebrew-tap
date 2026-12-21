class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.20/danger-0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "74e5c17f80e65b21b42613848441fb5c77fe9b50f2ac0815d5960f0c6fb35929"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.20/danger-0.1.20-x86_64-apple-darwin.tar.gz"
      sha256 "374cd51cdc02f58dd28405d09bddfe4149f1e9a4a0730cbbdd0801b867f43dcf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.20/danger-0.1.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55e6f34988760cc576bd83b128ea3b20d3780565397200d3d0384ead6367e831"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.20/danger-0.1.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5821d3ca615f9d95e5168e628ac1ba152f8fb95ca751900451970f9018017d3a"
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
