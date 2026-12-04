class AgentVm < Formula
  desc "Run AI coding agents in a disposable Linux VM per project"
  homepage "https://www.agent-vm.org/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-darwin-arm64.tar.gz"
      sha256 "d3b2305e1bd03d5aaf5d693792097a3a8dec66ba181e58999b881d5f088f4f99"
    end
    on_intel do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-darwin-amd64.tar.gz"
      sha256 "9748a06b1376d63ed53b96584ee77e2d4bdd80513edadb01b7c5fb7c5ce7d3c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-linux-arm64.tar.gz"
      sha256 "445597edfaf48faf511ceb6e196a19f9835374a0542cef8666b17a14f058c869"
    end
    on_intel do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-linux-amd64.tar.gz"
      sha256 "83fccb347d3176ebbe524fe9487d279ea32ba112f510fd5824e663a06b23a618"
    end
  end

  on_windows do
    on_arm do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-windows-arm64.tar.gz"
      sha256 "dfd8a954ed2eec86fd31455a75861509ce31567a2b76612de54b56bdf90a1826"
    end
    on_intel do
      url "https://github.com/sylvinus/agent-vm/releases/download/v0.3.2/agent-vm-0.3.2-windows-amd64.tar.gz"
      sha256 "12a1fb70dfe6128da4ac6950153d436aea8af2d4308482178a3471f49dffa6de"
    end
  end

  def install
    bin.install "agent-vm"
  end

  def caveats
    <<~EOS
      Build the base VM once:
        agent-vm setup
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-vm version").strip
  end
end
