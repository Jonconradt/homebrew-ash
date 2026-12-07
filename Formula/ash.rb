class Ash < Formula
  desc "AI assistant for bash, Fish, and zsh"
  homepage "https://github.com/Jonconradt/ash"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jonconradt/ash/releases/download/v0.33.0/ash-v0.33.0-darwin-arm64.tar.gz"
      sha256 "e7b31c60ba65f87b33185f040c98e5cb848d7f7cf4692108c7ad65ff5586c937"
    end
    on_intel do
      url "https://github.com/Jonconradt/ash/releases/download/v0.33.0/ash-v0.33.0-darwin-amd64.tar.gz"
      sha256 "5ad366293fda9037e192ce735f9f3e0b078bc8858072587e83a40e09b4bc3d3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jonconradt/ash/releases/download/v0.33.0/ash-v0.33.0-linux-arm64.tar.gz"
      sha256 "37de20a8b715a44cfbf9d8f45f3ef9c806a9d6cfc9377b0672237bbb2bbdf144"
    end
    on_intel do
      url "https://github.com/Jonconradt/ash/releases/download/v0.33.0/ash-v0.33.0-linux-amd64.tar.gz"
      sha256 "3ef8ab27870287af269f1128aed43635bf79eefeb7caaabdaf789164eb815e5f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "ash-v#{version}-#{os}-#{arch}" => "ash"
    bin.install "ash-broker"
    (lib / "ash").install "plugins"
    man1.install "usr/share/man/man1/ash.1"
    Dir["usr/share/man/*/man1/ash.1"].each do |page|
      locale = File.basename(File.dirname(File.dirname(page)))
      (share / "man" / locale / "man1").install page
    end
    (share / "licenses" / "ash").install "LICENSE"
    (share / "licenses" / "ash").install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ash version")
  end
end
