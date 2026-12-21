class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.22/danger-0.1.22-aarch64-apple-darwin.tar.gz"
      sha256 "f6b5bc8a178456945d4177c3e17181518e248207e5a57afd909194ef8a7afc4e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.22/danger-0.1.22-x86_64-apple-darwin.tar.gz"
      sha256 "c825852d8c0869d5758958fa7c6ee04be753901066d9e17e5fddc282931bf396"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.22/danger-0.1.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "314b6b22d723138f407592099a0064bce392cb3e5f118ac9c25f54941ce470c0"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.22/danger-0.1.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34757ef8e6847cea83bb0a6f78d387ae7bb889afdd53efcccba1a3b079320213"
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
