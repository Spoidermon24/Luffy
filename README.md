# My Mac Setup

My setup notes for getting back up and running on a fresh Mac.

* [Setup Road Map](#setup-road-map) — the order I follow.
* [Apps](Apps.md) — Homebrew casks, App Store apps, website downloads, and manual installs.
* [Brew Formulae](Brew-Formulae.md) — the command-line tools I install directly.
* [Brew Commands](Brew-Commands.md) — cheatsheet and commands I use.
* [Quick Setup](#quick-setup) — detailed steps and checks.

## Setup Road Map

1. Go through the macOS setup screen, sign in, and check Software Update.
2. Set up Finder, then go through System Settings for the Dock size, magnification, widgets, trackpad, and permissions.
3. Open the built-in apps I use and configure them.
4. Bring back Desktop, Documents, and Downloads files from the SSD if I have a copy there.
5. Go through [App Store Apps](Apps.md#app-store-apps), [Browser Downloads](Apps.md#browser-downloads), and the [manual app list](Apps.md#crack-apps).
6. Open Terminal and install the command-line tools. Set up Homebrew, then use Xcodes for full Xcode when I need it.
7. Set up Oh My Zsh, Powerlevel10k, and Zsh autosuggestions. Restore my dotfiles from the Luffy backup.
8. Install the [Brew Formulae](Brew-Formulae.md) and [Brew Casks](Apps.md#brew-casks) I need. Restore browser, launcher, terminal, and editor settings.
9. Sign in to GitHub, open an active project, and make sure I can run or build it.

## Quick Setup

Get Helium, Raycast, iTerm2, VS Code, GitHub, and one active project working first. Install the rest of [Apps](Apps.md) as I need them.

### 1. Keep the Setup Files Handy

Copy my live dotfiles into `dotfiles/` in the Luffy checkout for backup. The originals stay in their usual locations. Review the copies before committing and pushing them, then check that the backup is visible on GitHub. On a replacement Mac, clone Luffy to get the saved copies.

Keep the app exports and account recovery details somewhere private that I can access from the replacement Mac.

* A Helium bookmark export and a list of the browser extensions I want back.
* A Raycast settings export and its passphrase, kept separately in my password manager. If I use VS Code Settings Sync, check that it has finished syncing. Keep an iTerm2 settings export handy too.
* Access to my Apple Account, password manager, GitHub, and their two-factor recovery methods.

Export bookmarks from Helium's Bookmark Manager. Use **Export Settings & Data** in Raycast and the export controls in **iTerm2 → Settings → General → Settings**. [Raycast import and export](https://manual.raycast.com/import-export) · [iTerm2 settings](https://iterm2.com/documentation-preferences-general.html)

### 2. Set Up macOS

1. Finish the setup screens. Sign in to my Apple Account and password manager, connect to Wi-Fi, and check **System Settings → General → Software Update**.
2. In Finder, choose **View → Show Path Bar** and **View → Show Status Bar**. Use Icon View where I want it. Add the folders I use to the Finder sidebar, and enable **Show all filename extensions** in Finder Settings → Advanced.
3. In **System Settings → Desktop & Dock**, enable auto-hide and magnification, then turn off suggested and recent apps. Adjust the Dock size for the new display. In **System Settings → Trackpad**, enable secondary click and leave Tap to Click off.
4. Install Apple's command-line tools in Terminal and wait for the installer to finish. Full Xcode can wait until I need it.

```sh
xcode-select --install
xcode-select -p
```

### 3. Install Homebrew and My First Apps

Run the installer from [Homebrew](https://brew.sh/). Follow its **Next steps** to add Homebrew to my login shell. The following loads it in the current session on Apple silicon.

```sh
eval "$(/opt/homebrew/bin/brew shellenv)"
brew --version
brew install git gh
brew install --cask helium-browser raycast iterm2 visual-studio-code
```

For the first pass, open each app and check that its settings and shortcuts work.

| App | What to restore |
| --- | --- |
| Helium | Import the bookmarks HTML file from Bookmark Manager. Reinstall the extensions I use and sign in to websites through my password manager. |
| Raycast | Run **Import Settings & Data** and select the categories I need. Set my launcher hotkey and grant the macOS permissions required by the features I use. |
| iTerm2 | Import my saved settings if I have them. Check the default profile, font, colors, and key mappings. |
| VS Code | Sign in to the account I use for **Settings Sync**. Restore settings, extensions, and keybindings, then use **Shell Command: Install 'code' command in PATH** if `code` is unavailable. |

[Homebrew installation](https://docs.brew.sh/Installation) · [VS Code Settings Sync](https://code.visualstudio.com/docs/configure/settings-sync)

### 4. Restore My Shell and Git Settings

Install what my Zsh files expect. Skip either clone if its destination already contains the tool.

```sh
brew install nvm pyenv zsh-autosuggestions
mkdir -p "$HOME/.nvm"
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  "$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
```

1. Open `dotfiles/` in my Luffy checkout. Compare the saved copies with the new Mac's versions before restoring them.
2. Copy `.zshrc`, `.zprofile`, `.bash_profile`, and `.p10k.zsh` into my home directory.
3. My old `.zshrc` and `.zprofile` are symlinks into `~/.mac-setup/dotfiles/`. The copies contain their contents and can go directly into my home directory. Review user-specific paths and startup commands before opening a new terminal.
4. Open a new iTerm2 session. Run `command -v brew git gh pyenv nvm` to check that my shell can find the tools. If the prompt icons are missing, select a Powerlevel10k-compatible font in iTerm2.

### 5. Get One Project Running

Start with GitHub. Choose the Git protocol I use during sign-in, then clone an active repo. For SSH, use [GitHub's key setup steps](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) on the replacement Mac.

```sh
gh auth login
gh auth status
```

Set my Git commit name and email on the new Mac. Run `gh repo clone OWNER/REPO` with the actual repository name. Open the checkout in VS Code and read its setup instructions before picking a runtime.

* **Node** — when the checkout has a `.nvmrc`, run `nvm install` and `nvm use` from the project folder. Otherwise use the version required by the project. My old Mac has Node 16, 22, and 24 under nvm. Install 16 only if an older project requires it. Use the package manager named by the project and run its documented check. [nvm instructions](https://github.com/nvm-sh/nvm)
* **Python** — install the project's Python version with `pyenv` if needed. In the repo, run `python -m venv .venv` and `source .venv/bin/activate`, then install dependencies using the project's instructions. Use `pipx` for standalone Python CLIs.
* **Xcode** — run `brew install --cask xcodes-app`. Use Xcodes to download and select the Xcode version the project needs. Launch that Xcode, finish first-run setup, and install the simulator runtime if the project uses one. Confirm the selection with `xcodebuild -version`, then build or run the project. Add CocoaPods if the project uses it. [Xcodes](https://github.com/XcodesOrg/XcodesApp)

Use [Brew Formulae](Brew-Formulae.md) for the other CLI tools. Install Java or media utilities when I have a project that needs them.

### 6. Finish the Rest of the Setup

* Use [Apps](Apps.md) to install the remaining casks and open the App Store listings. Use the all-casks command if I want the full app set on the replacement Mac.
* In Glaze, recover the custom apps from Glaze or their project sources. Open one to check that it works.
* In Final Cut Pro and DaVinci Resolve, open an existing project or library and relink its media if needed. In Plex or Jellyfin, reconnect the media locations I already have and play a sample.
* Open one important browser bookmark, confirm my Raycast hotkey works, and run or build one active project before I call the setup done.
