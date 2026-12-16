cask "threemf" do
  version "1.10.2"
  sha256 "4d6a92fec77ea089ee822fd0fa8788fbe1ef62681ab4b31113d0985ac7603bbc"

  url "https://github.com/guanchzhou/threemf/releases/download/v#{version}/threemf.zip"
  name "threemf"
  desc "Quick Look plugin for previewing .3mf, .stl, and .gcode 3D printing files"
  homepage "https://github.com/guanchzhou/threemf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "threemf.app"

  uninstall quit: [
    "com.andreymaltsev.3mf-quicklook",
    "com.andreymaltsev.3mf-quicklook.findersync",
    "com.andreymaltsev.3mf-quicklook.preview",
    "com.andreymaltsev.3mf-quicklook.thumbnail",
  ]

  zap trash: [
    "~/Library/Application Scripts/com.andreymaltsev.3mf-quicklook",
    "~/Library/Application Scripts/com.andreymaltsev.3mf-quicklook.findersync",
    "~/Library/Application Scripts/com.andreymaltsev.3mf-quicklook.mdimporter",
    "~/Library/Application Scripts/com.andreymaltsev.3mf-quicklook.preview",
    "~/Library/Application Scripts/com.andreymaltsev.3mf-quicklook.thumbnail",
    "~/Library/Caches/com.andreymaltsev.3mf-quicklook",
    "~/Library/Containers/com.andreymaltsev.3mf-quicklook",
    "~/Library/Containers/com.andreymaltsev.3mf-quicklook.findersync",
    "~/Library/Containers/com.andreymaltsev.3mf-quicklook.mdimporter",
    "~/Library/Containers/com.andreymaltsev.3mf-quicklook.preview",
    "~/Library/Containers/com.andreymaltsev.3mf-quicklook.thumbnail",
    "~/Library/Preferences/com.andreymaltsev.3mf-quicklook.plist",
    "~/Library/Saved Application State/com.andreymaltsev.3mf-quicklook.savedState",
  ]
end
