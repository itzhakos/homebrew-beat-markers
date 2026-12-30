cask "beat-markers" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/itzhakos/premiere-beat-markers/releases/download/v#{version}/BeatMarkers-#{version}.zip"
  name "Beat Markers"
  desc "Premiere Pro panel that finds the beats of a song and adds markers on them"
  homepage "https://github.com/itzhakos/premiere-beat-markers"

  livecheck do
    url :url
    strategy :github_latest
  end

  # A CEP extension panel: Premiere Pro loads it from this folder at launch.
  artifact "com.goat.beatmarkers",
           target: "#{Dir.home}/Library/Application Support/Adobe/CEP/extensions/com.goat.beatmarkers"

  # The panel is not signed. Adobe apps only load unsigned panels when PlayerDebugMode is on
  # for the CEP runtime they use; CSXS 9 to 13 covers Premiere Pro 2019 and later.
  postflight_steps do
    run "/usr/bin/defaults",
        args:           ["write", "com.adobe.CSXS.9", "PlayerDebugMode", "1"],
        writable_paths: ["Library/Preferences"],
        writable_base:  :home
    run "/usr/bin/defaults",
        args:           ["write", "com.adobe.CSXS.10", "PlayerDebugMode", "1"],
        writable_paths: ["Library/Preferences"],
        writable_base:  :home
    run "/usr/bin/defaults",
        args:           ["write", "com.adobe.CSXS.11", "PlayerDebugMode", "1"],
        writable_paths: ["Library/Preferences"],
        writable_base:  :home
    run "/usr/bin/defaults",
        args:           ["write", "com.adobe.CSXS.12", "PlayerDebugMode", "1"],
        writable_paths: ["Library/Preferences"],
        writable_base:  :home
    run "/usr/bin/defaults",
        args:           ["write", "com.adobe.CSXS.13", "PlayerDebugMode", "1"],
        writable_paths: ["Library/Preferences"],
        writable_base:  :home
  end

  zap trash: [
    "~/Library/Caches/CSXS/cep_cache/PPRO_*_com.goat.beatmarkers.panel",
    "~/Library/Logs/CSXS/CEPHtmlEngine*-PPRO-*-com.goat.beatmarkers.panel*.log",
  ]

  caveats <<~EOS
    Restart Premiere Pro, then open Window > Extensions > Beat Markers.

    Beat Markers is not signed, so the installer turned on Adobe's PlayerDebugMode,
    the setting that lets Adobe apps load unsigned extension panels. Uninstalling
    leaves it on, because other panels may need it. To turn it off:
      for v in 9 10 11 12 13; do defaults delete com.adobe.CSXS.$v PlayerDebugMode; done

    Audio is decoded with the built-in afconvert. Installing ffmpeg (brew install ffmpeg)
    adds formats afconvert cannot read.
  EOS
end
