cask "threemf" do
  version "1.10.1"
  sha256 "b111843a17cce696277db641dd1b27905dd106560de45d7d01f563c66281f72d"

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
