cask "smbfix-desktop" do
  version "1.0.0"
  sha256 "883efd647995172315fa10579df196448d280459eb71a6702c8f786ad98dea1c"

  url "http://localhost:8080/api/download/desktop-mac"
  name "SMBFix Desktop"
  desc "AI-powered skills for small business — runs locally, your data stays private"
  homepage "https://thesmbfix.com/download"

  livecheck do
    url "https://thesmbfix.com/api/app-version"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :monterey"

  app "SMBFix Desktop.app"

  zap trash: [
    "~/Library/Application Support/SMBFix Desktop",
    "~/Library/Preferences/com.thesmbfix.desktop.plist",
    "~/Library/Caches/com.thesmbfix.desktop",
    "~/Library/Logs/SMBFix Desktop",
    "~/.smbfix",
  ]
end
