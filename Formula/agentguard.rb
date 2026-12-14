class Agentguard < Formula
  desc "Review network requests and rewind workspace changes for coding agents"
  homepage "https://github.com/akshatrawat095/AgentGuard"
  version "0.1.3"
  license "MIT"

  on_macos do
    url "https://github.com/akshatrawat095/AgentGuard/releases/download/v#{version}/agentguard-macos-aarch64.tar.gz"
    sha256 "01dce13485bac50d860bf69dd2616f7ed739d7b948107b2e1f7a835430357ce7"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/akshatrawat095/AgentGuard/releases/download/v#{version}/agentguard-cli-linux-x86_64.tar.gz"
    sha256 "bcfd4fb17265d983c7998a439ccb0b979294f9a398123e7da65a5e884c88e397"
    depends_on arch: :x86_64
  end

  def install
    bin.install "agentguard"
    bin.install "agentguard-ui" if OS.mac?
  end

  def caveats
    return unless OS.linux?

    "This formula installs the Linux CLI. Use agentguard run --interactive --no-ui -- <command> for terminal approvals."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentguard --version")
    assert_path_exists bin/"agentguard-ui" if OS.mac?
  end
end
