cask "kakocloud" do
  version "0.1.19"
  sha256 "9623302af0df592df04e6840f1b785803b31e1e4256b7bc09d985309b0960fb3"

  url "https://updates.kakox.net/releases/macos/0.1.19/9623302af0df592df04e6840f1b785803b31e1e4256b7bc09d985309b0960fb3/kako-desktop-macos-arm64-0.1.19.tar.gz"
  name "KakoCloud"
  desc "KakoCloud desktop proxy client"
  homepage "https://kakocloud.pro"

  depends_on arch: :arm64

  app "kako_desktop.app", target: "KakoCloud.app"

  zap trash: [
    "~/Library/Application Support/Kako",
    "~/Library/Application Support/pro.kakocloud.desktop",
    "~/Library/Preferences/pro.kakocloud.desktop.plist",
    "~/Library/Saved Application State/pro.kakocloud.desktop.savedState",
  ]

  caveats <<~EOS
    If macOS reports that KakoCloud cannot be verified (ad-hoc builds):
      1. Click "Done" and open System Settings -> Privacy & Security -> Open Anyway
         (系统设置 → 隐私与安全性 → 仍要打开).
      2. Or run in Terminal:
           xattr -cr /Applications/KakoCloud.app
  EOS
end
