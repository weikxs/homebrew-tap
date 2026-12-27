# This file is written by Supercy's release workflow (scripts/release/homebrew-cask.sh). DO NOT EDIT.
cask "supercy" do
  version "0.1.1"
  sha256 "ccde7e7bffa0c8c37fecc4941df942af1bf8caacf6f98631a2d61f36a7ca4b28"

  url "https://github.com/weikxs/supercy/releases/download/v#{version}/supercy_#{version}_darwin_arm64.dmg"
  name "Supercy"
  desc "Lightweight menu bar clipboard manager"
  homepage "https://github.com/weikxs/supercy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Supercy.app"

  # The app is not signed by Apple: without this, macOS refuses to open it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Supercy.app"]
  end

  # No zap stanza: the clipboard history, its key in the login keychain and the settings are never
  # removed by Homebrew.
end
