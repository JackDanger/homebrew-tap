class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.24/danger-0.1.24-aarch64-apple-darwin.tar.gz"
      sha256 "22c6f02593cad158b953756bcce2a0a60c69d98eb2d6ccdaff51e96d3dd073df"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.24/danger-0.1.24-x86_64-apple-darwin.tar.gz"
      sha256 "c364e63e7ea138b70f4468420c676a04dfdbf7d57abe07aef21121bbc17564da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.24/danger-0.1.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92e39912a8f840483276327ff8067656d16ee6610738b6f2e0eefe78bfe39b8d"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.24/danger-0.1.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1df285dcaa7a6419c8dc4a380fe20ffc0dda7b76c85e36b8e28acf456d8ba89"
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
