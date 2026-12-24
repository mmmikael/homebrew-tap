cask "mdviewer" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "75c12c1064d41b055059f23916de9f7f86406876dfd04af28f5305fe15aded52",
         intel: "7fc3a5cef645404ced20c9c28b8dc4e3030fc2a1b4ad185fa91906c8794ae508"

  url "https://github.com/mmmikael/mdviewer/releases/download/v#{version}/MDViewer_#{version}_#{arch}.dmg"
  name "MDViewer"
  desc "Markdown viewer with live reload, Quick Look previews and AI summaries"
  homepage "https://github.com/mmmikael/mdviewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MDViewer.app"

  zap trash: [
    "~/Library/Application Support/com.mmmikael.mdviewer",
    "~/Library/Caches/com.mmmikael.mdviewer",
    "~/Library/Saved Application State/com.mmmikael.mdviewer.savedState",
    "~/Library/WebKit/com.mmmikael.mdviewer",
  ]
end
