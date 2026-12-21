class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.21/danger-0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "0bfa54502d1b45954f5624198168fb0cf1603a8af23faca5e88a0be46737087d"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.21/danger-0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "9a01f69ca3048c7ac50768d87a6a69ee54c52b593d4de14a86eb694267279558"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.21/danger-0.1.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad40dd18d3b607bb3a695706e67e94abdc0c89d5c6d5747ec3d7dd9be8cf856"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.21/danger-0.1.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abde453f8a672d84b99c78a2845603c3349eea273dcdb2ecfa4cdbe9cb35e692"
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
