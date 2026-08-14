class Tab < Formula
  desc "Cross-platform terminal autocomplete plugin with fuzzy history matching"
  homepage "https://github.com/okisdev/tab"
  version "0.7.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okisdev/tab/releases/download/v0.7.4/tab_v0.7.4_darwin_arm64.tar.gz"
      sha256 "9d8c008c47dcb91ea9734e5508f2635a515f4ac4e7bc90fc05d1dd1dbf49e615"
    else
      url "https://github.com/okisdev/tab/releases/download/v0.7.4/tab_v0.7.4_darwin_amd64.tar.gz"
      sha256 "0af393f04d6cfad76238ddec079a24a7a78b41f929cd59889fe6e98ab368ab5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/okisdev/tab/releases/download/v0.7.4/tab_v0.7.4_linux_arm64.tar.gz"
      sha256 "068e93fe84845bb2e3df8e8da35d98964ef9ccd832ae0251e4edd2dfdb248484"
    else
      url "https://github.com/okisdev/tab/releases/download/v0.7.4/tab_v0.7.4_linux_amd64.tar.gz"
      sha256 "71a5a1142063596a854eb5c86de2ad58d5894ce3fa310bcee4e6e8289cad344e"
    end
  end

  def install
    bin.install "tab"
    bin.install "tab-daemon"
  end

  def caveats
    <<~EOS
      activate tab in your shell:
        zsh:  eval "\$(tab init zsh)"   # ~/.zshrc
        bash: eval "\$(tab init bash)"  # ~/.bashrc
        fish: tab init fish > ~/.config/fish/conf.d/tab.fish

      then install the background service:
        tab install
    EOS
  end

  service do
    run [opt_bin/"tab-daemon"]
    keep_alive true
    log_path var/"log/tab/daemon.log"
    error_log_path var/"log/tab/daemon.err.log"
  end

  test do
    assert_match "tab", shell_output("\#{bin}/tab --help")
  end
end
