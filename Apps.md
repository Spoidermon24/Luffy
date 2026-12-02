# Apps

## Brew Casks

Homebrew install names for the apps I use. The [copyable command](#install-all-brew-casks) is at the bottom.

| App | Cask |
| --- | --- |
| Antigravity | `antigravity` |
| Ardia | `ardia-browser/tap/ardia` |
| ChatGPT | `chatgpt` |
| Dia | `thebrowsercompany-dia` |
| Discord | `discord` |
| Glaze | `raycast-glaze` |
| HandBrake | `handbrake-app` |
| Helium | `helium-browser` |
| Hidden Bar | `hiddenbar` |
| Inkscape | `inkscape` |
| iTerm2 | `iterm2` |
| Jellyfin | `jellyfin` |
| MKVToolNix | `mkvtoolnix-app` |
| Notion | `notion` |
| Notion Calendar | `notion-calendar` |
| Plex Media Server | `plex-media-server` |
| Proton VPN | `protonvpn` |
| Raycast | `raycast` |
| SelfControl | `selfcontrol` |
| Stats | `stats` |
| Telegram | `telegram` |
| Visual Studio Code | `visual-studio-code` |
| VLC | `vlc` |
| Xcodes | `xcodes-app` |
| Yab | `yetanotherbrowser/tap/yab` |

Ardia and Yab use their developers’ taps. For an existing copy of Yab from the website, use `brew install --cask --adopt yetanotherbrowser/tap/yab` to keep the current app and profile. [Ardia tap](https://github.com/ardia-browser/homebrew-tap) · [Yab tap](https://github.com/yetanotherbrowser/homebrew-tap)

Install and switch Xcode versions from **Xcodes**. For Glaze, reinstall or rebuild Mac Setup, Sonic Pro, SubsTrack, and Video Downloader from Glaze or their project sources.

## App Store Apps

* [ComicMonster](https://apps.apple.com/in/app/comicmonster/id1454166449?mt=12)
* [DaVinci Resolve (App Store edition)](https://apps.apple.com/in/app/davinci-resolve/id571213070?mt=12) — keep this edition for my setup.
* [Keynote Creator Studio](https://apps.apple.com/in/app/keynote-design-presentations/id361285480?platform=mac)
* [MKPlayer](https://apps.apple.com/in/app/mkplayer-mkv-media-player/id1335612105?mt=12)
* [Numbers Creator Studio](https://apps.apple.com/in/app/numbers-make-spreadsheets/id361304891?platform=mac)
* [Pages Creator Studio](https://apps.apple.com/in/app/pages-create-documents/id361309726?platform=mac)

## Browser Downloads

These are the websites to use for a reinstall.

* Cork — [project site](https://corkmac.app/)
* SF Symbols Beta — [Apple Developer](https://developer.apple.com/sf-symbols/)
* uTorrent Web — [uTorrent downloads](https://www.utorrent.com/downloads/mac/)

## Crack Apps

* [4K Video Downloader+](https://www.torrentmac.net/4k-video-downloader-plus-pro-26-3-0/)
* [CleanMyMac 5](https://www.torrentmac.net/cleanmymac-5-5-6-rev16/)
* [Compressor Creator Studio](https://www.torrentmac.net/compressor-6-0/)
* [Final Cut Pro](https://www.torrentmac.net/final-cut-pro-13-0/)
* [Infuse](https://www.torrentmac.net/infuse-8-pro-8-5-3/)
* [Motion Creator Studio](https://www.torrentmac.net/motion-6-2/)
* [RAR Extractor Max](https://www.torrentmac.net/rar-extractor-max-unzip-file-13-9-4/)
* [Smart Converter Pro 3](https://www.torrentmac.net/smart-converter-pro-3-1-6/)

## Install All Brew Casks

On a fresh Mac with Homebrew installed, copy this command. Fully qualified names tell Homebrew which developer taps to use.

```sh
brew install --cask \
  antigravity ardia-browser/tap/ardia chatgpt thebrowsercompany-dia discord \
  raycast-glaze handbrake-app helium-browser hiddenbar inkscape iterm2 jellyfin \
  mkvtoolnix-app notion notion-calendar plex-media-server protonvpn raycast \
  selfcontrol stats telegram visual-studio-code vlc xcodes-app \
  yetanotherbrowser/tap/yab
```
