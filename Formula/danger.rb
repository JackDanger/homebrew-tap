class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.3.2/danger-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "3369203340882b7482fbadb3c74c3bd242a8471010af7b6722fba594043f4f0d"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.3.2/danger-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "1cdbdde2379438ea5177f59340ff8a510caa203e818e223d0ea1320bc5824dba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.3.2/danger-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6c12c277fa8a1a7ee81354026c97fdf3ba89141449682f6150508e1b8341a23"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.3.2/danger-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0dbf3fe9f0c17593f690c53209461ae9b0c0043767062ddf8356b7f9ec3fb880"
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
