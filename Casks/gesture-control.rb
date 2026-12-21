cask "gesture-control" do
  version "0.5.0"
  sha256 "e4b814793e80202992f7f42da2b47471bee7dc31981838ebd8df4f0d0992d9b7"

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
