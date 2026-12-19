class Agentguard < Formula
  desc "Review network requests and rewind workspace changes for coding agents"
  homepage "https://github.com/akshatrawat095/AgentGuard"
  version "0.1.4"
  license "MIT"

  on_macos do
    url "https://github.com/akshatrawat095/AgentGuard/releases/download/v#{version}/agentguard-macos-aarch64.tar.gz"
    sha256 "f81886181c20ad3a97efa1c0481974ad47b1336ae7af09c821a078b008ae0e72"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/akshatrawat095/AgentGuard/releases/download/v#{version}/agentguard-cli-linux-x86_64.tar.gz"
    sha256 "fdffa3fd19e3d72a050bbdde3b3fc7909b25ad802953882f2360a8c5d93d864a"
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
