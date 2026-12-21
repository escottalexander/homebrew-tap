cask "gesture-control" do
  version "0.5.1"
  sha256 "751584159b75429b18e64fb8350361ad283f04e4bbd6a30b9d7e0cbf301e3671"

  url "https://github.com/escottalexander/gesture-control/releases/download/v#{version}/Gesture-Control-#{version}-macos.zip"
  name "Gesture Control"
  desc "Hand and face gestures for any app, from your webcam"
  homepage "https://github.com/escottalexander/gesture-control"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Gesture Control.app"

  # The app isn't notarized, so macOS would refuse to open a downloaded copy. Clearing the
  # download mark lets it open; it then asks for the camera and Accessibility as usual.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Gesture Control.app"],
        must_succeed:   false,
        writable_paths: ["Gesture Control.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Application Support/Gesture Control"
end
