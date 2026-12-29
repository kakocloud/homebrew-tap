cask "kakocloud" do
  version "0.1.24"
  sha256 "ea0ff210819b5506a52583646b88b37d38f5aa1d26789a14d84488beb0a26f50"

  url "https://updates.kakox.net/releases/macos/0.1.24/ea0ff210819b5506a52583646b88b37d38f5aa1d26789a14d84488beb0a26f50/KakoCloud-macos-arm64-0.1.24.dmg"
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
