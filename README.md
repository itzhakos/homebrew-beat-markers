# Homebrew tap for Beat Markers

[Beat Markers](https://github.com/itzhakos/premiere-beat-markers) is a Premiere Pro panel that
finds the beats of a song locally and adds markers on them.

```sh
brew install --cask itzhakos/beat-markers/beat-markers
```

Then restart Premiere Pro and open **Window ▸ Extensions ▸ Beat Markers**.

- Update: `brew update && brew upgrade --cask beat-markers`
- Remove: `brew uninstall --cask beat-markers`

The cask copies the panel into `~/Library/Application Support/Adobe/CEP/extensions/` and,
because the panel is not signed, turns on Adobe's `PlayerDebugMode` for CEP 9 to 13.
`scripts/release.sh` in the main repository bumps `Casks/beat-markers.rb` on every release.
