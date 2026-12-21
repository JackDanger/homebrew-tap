class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.12/danger-0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "3ae164c1288f69f72bb298118ab35bd97391a78934467bc13cdf9b3ebddbbd7e"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.12/danger-0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "6b7816a598f441bc441265e8f1a157cafabdc2aeee9cecb64c7b2b173a487535"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.12/danger-0.1.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b1ff4326e009262e0d65903a2856e3ce6ad219dc138488778f963d8b0787889"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.12/danger-0.1.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "562fd6454482e37ad6f72cf69f5313b199749535b68335fef1fe68056a1964d7"
    end
  end

  depends_on "rust"

  def install
    bin.install "bin/danger"
    lib.install "lib/danger"
    generate_completions_from_executable(bin/"danger", "completions")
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
  end
end
