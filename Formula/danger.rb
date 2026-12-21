class Danger < Formula
  desc "Model-check concurrent programs and compile them to native code"
  homepage "https://github.com/JackDanger/danger"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.16/danger-0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "cddbe887bbc89a137787100b9ed7acd42dfef194e72e73acf8b5bc12fa0ffd62"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.16/danger-0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "a344bdd8d2f671a2afdb0dc53b9cd8797c70d830ad1e050c8153a68edf07c806"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JackDanger/danger/releases/download/v0.1.16/danger-0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24bde6db06d761d782ef17de61330cca1b8765848ed7efe20461091a5b8d6cf8"
    else
      url "https://github.com/JackDanger/danger/releases/download/v0.1.16/danger-0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70e378ca8ce94aa8e2c9ce6a67e8b672be67f2c6686a6ea3565b25c240ef93d1"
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
