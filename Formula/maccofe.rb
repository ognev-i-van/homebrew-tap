class Maccofe < Formula
  desc "Menu bar app that keeps a MacBook running with the lid closed"
  homepage "https://github.com/ognev-i-van/maccofe"
  url "https://github.com/ognev-i-van/maccofe/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1328474d0371b18fd0850bf0441420b810ab1e686e22eab273631e87e1880e73"
  license "MIT"

  depends_on "rust" => :build
  depends_on macos: :sequoia

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    # Only the bundle is installed: "maccofe" in bin is the script.
    system "cargo", "install", *std_cargo_args(root: buildpath/"cargo-root")
    system "./bundle.sh", prefix
    inreplace "maccofe", "app=/Applications/MacCofe.app", "app=#{opt_prefix}/MacCofe.app"
    bin.install "maccofe"
  end

  def caveats
    <<~EOS
      Before the first use, allow MacCofe to switch the system sleep flag:
        maccofe setup
      It asks for an administrator password and adds /etc/sudoers.d/maccofe. The rule
      lets any program running under your user run "pmset -a disablesleep 0" and "1"
      without a password, and nothing else.

      Start the app:
        maccofe

      Before uninstalling, remove that rule and restore normal sleep:
        maccofe remove
      "brew uninstall" alone leaves the rule in place.
      If MacCofe is already uninstalled, quit it from its menu, then run:
        sudo pmset -a disablesleep 0 && sudo rm /etc/sudoers.d/maccofe

      After an upgrade, restart the app:
        maccofe quit && maccofe

      A running Mac in a closed bag gets hot. Keep an eye on it.
    EOS
  end

  test do
    app = prefix/"MacCofe.app"
    system "/usr/bin/codesign", "--verify", "--strict", app
    system "/usr/bin/plutil", "-lint", app/"Contents/Info.plist"
    assert_match "Usage: maccofe", shell_output("#{bin}/maccofe help 2>&1", 2)
  end
end
