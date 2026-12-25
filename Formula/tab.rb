class Tab < Formula
  desc "Cross-platform terminal autocomplete plugin with fuzzy history matching"
  homepage "https://github.com/okisdev/tab"
  version "0.7.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okisdev/tab/releases/download/v0.7.5/tab_v0.7.5_darwin_arm64.tar.gz"
      sha256 "04aec8d2b7c7d0fe402eba943bd1b516666fb7af65a408bcbe94ebf4d7047f7b"
    else
      url "https://github.com/okisdev/tab/releases/download/v0.7.5/tab_v0.7.5_darwin_amd64.tar.gz"
      sha256 "d92c39b6819506ab2ee6f3ae6df981a41c9a69af975597a9f666e7f3e5772016"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/okisdev/tab/releases/download/v0.7.5/tab_v0.7.5_linux_arm64.tar.gz"
      sha256 "cebdcb5c0b0ef429e116adffa75c162f7367d37810069e615b754845baa35bae"
    else
      url "https://github.com/okisdev/tab/releases/download/v0.7.5/tab_v0.7.5_linux_amd64.tar.gz"
      sha256 "54181eed3faa4ce4b107e49c6f9a2da856e31f4055b68ddac41ef7d28aeefba6"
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
