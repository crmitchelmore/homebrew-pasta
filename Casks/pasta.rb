cask "pasta" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.12.1"
  sha256 arm:   "ab77ee105f796c5ce700aa87399e67e376e4174ac58c44b1cb7b6c8bae560268",
         intel: "019e5c865810d44904470031854e9f45125deebca110d647c9b1ad3948757fe6"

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
