class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.25/danger-0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "2a574e72a3e00d6add0b15a066a658f62b172608cd7d0fe67a039c2d2b4b84fb"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.25/danger-0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "6f7531965bcef13c939d506f2075d7aba4b7beae39592555c12e37ac9a998b15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.25/danger-0.1.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1adfdcc7581108907822553d3b811557e77a7c68962ea174008533d83d29fccd"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.25/danger-0.1.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd6c7b559901d6523756fa2bc403898886c81bb89753617da49a7133344fe79a"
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
