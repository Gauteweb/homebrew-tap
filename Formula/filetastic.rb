class Filetastic < Formula
  desc "File explorer with a browser-style address bar and one button for hidden files"
  homepage "https://github.com/Gauteweb/Filetastic"
  url "https://github.com/Gauteweb/Filetastic/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "eee4ab0ced2795c1fe7f339f530eb057d4a0792bd41199f968e6de5df1a99614"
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
