class Filetastic < Formula
  desc "File explorer with a browser-style address bar and one button for hidden files"
  homepage "https://github.com/Gauteweb/Filetastic"
  url "https://github.com/Gauteweb/Filetastic/archive/refs/tags/v2.1.tar.gz"
  sha256 "bedb3df09996b8f093516588ce1012f5230cc2168f4f7e21881c59e7f811b7c6"
  license "GPL-3.0-or-later"

  depends_on macos: :sonoma

  def install
    system "./build-app.sh"
    prefix.install "Filetastic.app"
  end

  def caveats
    <<~EOS
      Start the app with:
        open "#{opt_prefix}/Filetastic.app"

      To find it in Launchpad and Spotlight, add a link in ~/Applications:
        mkdir -p ~/Applications && ln -sf "#{opt_prefix}/Filetastic.app" ~/Applications/

      To browse the Trash and other protected folders, give Filetastic
      "Full Disk Access" in System Settings > Privacy & Security.
      If Filetastic doesn't show up when you click + and search, drag the
      app into the list instead (Spotlight doesn't index Homebrew's folder).
      To show the app in Finder:
        open -R "#{opt_prefix}/Filetastic.app"

      After `brew upgrade filetastic`, quit the running app and open it again.
    EOS
  end

  test do
    app = prefix/"Filetastic.app"
    assert_predicate app/"Contents/MacOS/Filetastic", :executable?
    assert_match "app.feditastic.filetastic",
                 shell_output("/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' '#{app}/Contents/Info.plist'")
  end
end
