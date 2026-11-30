class Filetastic < Formula
  desc "File explorer with a browser-style address bar and one button for hidden files"
  homepage "https://github.com/Gauteweb/Filetastic"
  url "https://github.com/Gauteweb/Filetastic/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "c956f73686ba0bd1309b6683a3bbd74a0358ab1f2c86ed53790ae58838ba1765"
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
