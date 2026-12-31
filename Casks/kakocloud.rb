cask "kakocloud" do
  version "0.1.28"
  sha256 "f93da4484929367ec193533e7b3881ae616b2504d29ed97a48a2239725987bd0"

  url "https://updates.kakox.net/releases/macos/0.1.28/f93da4484929367ec193533e7b3881ae616b2504d29ed97a48a2239725987bd0/KakoCloud-macos-arm64-0.1.28.dmg"
  name "KakoCloud"
  desc "KakoCloud desktop proxy client"
  homepage "https://kakocloud.pro"

  depends_on arch: :arm64

  app "KakoCloud.app"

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
