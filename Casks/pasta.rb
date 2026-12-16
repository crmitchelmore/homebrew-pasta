cask "pasta" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.12.0"
  sha256 arm:   "f8b34601d8cfe7c5a3a38cec48f49bc01cbb10c784d7dda165f42ee67fdda45d",
         intel: "323231f5b7ddfdaa0c88d8dbe09466454b35ecbf70c4b887cc9574bd7a938593"

  url "https://github.com/crmitchelmore/pasta/releases/download/v#{version}/Pasta-#{version}-#{arch}.dmg"
  name "Pasta"
  desc "Blazing-fast, local-first clipboard history manager for macOS"
  homepage "https://pasta.thinkplay.chatgpt.site"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Pasta.app"

  zap trash: [
    "~/Library/Application Support/Pasta",
    "~/Library/Caches/com.pasta.clipboard",
    "~/Library/Preferences/com.pasta.clipboard.plist",
  ]
end
