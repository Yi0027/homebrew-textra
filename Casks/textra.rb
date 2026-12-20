cask "textra" do
  arch arm: "AppleSilicon-arm64", intel: "Intel-x86_64"

  version "1.0.0"
  sha256 arm:   "0d4710c313b3a78d3d972c9670dc9035b3728b0a7276adeb3919fa51f85b33ba",
         intel: "83a682c86d91684dcd5685188756b213dff28b730d52f50c7ca0aece84155831"

  url "https://github.com/Yi0027/Textra/releases/download/v#{version}/Textra-#{version}-#{arch}.dmg"
  name "Textra"
  desc "Local-first Markdown editor and knowledge base for macOS"
  homepage "https://github.com/Yi0027/Textra"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Textra.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Textra.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Scripts/io.github.yi0027.Textra",
    "~/Library/Containers/io.github.yi0027.Textra",
  ]
end
