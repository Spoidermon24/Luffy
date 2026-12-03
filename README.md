# My Mac Setup

My setup notes for getting back up and running on a fresh Mac.

* [Setup Road Map](#setup-road-map) — Breif order.
* [Apps](Apps.md) — Homebrew casks, Formulae, App Store apps, website downloads, and cracked apps.
* [Brew Commands](Brew-Commands.md) — Homebrew cheatsheet & commands.
* [Quick Setup](#quick-setup) — Detailed steps and checks.

## Setup Road Map

1. Go through the macOS welcome setup.
2. Set up Finder preferences, then go through System Settings.
3. Open the built-in apps I use and configure them.
4. Bring back Desktop, Documents, and Downloads files from the SSD if I have a copy there.
5. Open Terminal and install the command-line tools, Set up Oh My Zsh, Powerlevel10k, Zsh autosuggestions, replace & configure dotfiles(you have to reload shell after replacing dotfiles for it to work) from the Luffy backup.
6. Install [Apps](Apps.md) brew casks, app store apps, browser apps, crack apps(install utorrent first for crack apps to downlaod).
7. Install the [Brew Formulae](Apps.md#Brew-Formulae) I need.
8. Restore raycast backup from icloud & configure it

## Quick Setup

After finishing macOS setup and Software Update, open Terminal on the Apple silicon Mac. Copy one command at a time and wait for it to finish before moving on. Use the same Terminal window through the dotfiles step.

### 1. Install Apple’s Command Line Tools

```sh
xcode-select --install
```

Click **Install** when macOS prompts you. Once the installer finishes, check that the tools are ready.

```sh
xcode-select -p
```

On a fresh Mac, this should show `/Library/Developer/CommandLineTools`. [Apple’s installation guide](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/)

### 2. Install Homebrew

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Load Homebrew in this Terminal window. The saved `.zprofile` will load it automatically in future sessions after I restore the dotfiles.

```sh
eval "$(/opt/homebrew/bin/brew shellenv)"
```

Check that Homebrew works.

```sh
brew --version
```

### 3. Install Oh My Zsh and Powerlevel10k

Clone Oh My Zsh into the location my `.zshrc` expects.

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
```

Install Powerlevel10k as an Oh My Zsh theme. My saved `.zshrc` selects it and `.p10k.zsh` restores my prompt settings. [Powerlevel10k setup](https://github.com/romkatv/powerlevel10k#oh-my-zsh)

```sh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
```

### 4. Install the tools my shell uses

Install Zsh autosuggestions.

```sh
brew install zsh-autosuggestions
```

Install `pyenv`, which my `.zprofile` and `.zshrc` load.

```sh
brew install pyenv
```

Install `nvm`, which my `.zshrc` uses to load Node versions.

```sh
brew install nvm
```

Create the directory `nvm` expects.

```sh
mkdir -p "$HOME/.nvm"
```

### 5. Restore my dotfiles

Make a temporary folder for the Luffy checkout.

```sh
luffy_dir="$(mktemp -d)"
```

Download the backup into that folder.

```sh
git clone --depth=1 https://github.com/Spoidermon24/Luffy.git "$luffy_dir"
```

Copy each file separately. If Terminal asks before replacing a file, check whether I want to keep the Mac’s existing copy first.

```sh
cp -i "$luffy_dir/dotfiles/.zprofile" "$HOME/.zprofile"
```

```sh
cp -i "$luffy_dir/dotfiles/.zshrc" "$HOME/.zshrc"
```

```sh
cp -i "$luffy_dir/dotfiles/.bash_profile" "$HOME/.bash_profile"
```

```sh
cp -i "$luffy_dir/dotfiles/.p10k.zsh" "$HOME/.p10k.zsh"
```

Reload Zsh so it picks up the restored settings.

```sh
exec /bin/zsh -l
```

If the prompt icons look wrong in iTerm2, install and select the [recommended Powerlevel10k font](https://github.com/romkatv/powerlevel10k#fonts).

### 6. Install my apps and restore Raycast

- Install the [Homebrew casks](Apps.md#brew-casks) and [formulae](Apps.md#brew-formulae) I need. Use [Apps.md](Apps.md) for the remaining manual installs.
- Open Raycast and run **Import Settings & Data**. Select my `.rayconfig` backup from iCloud Drive, enter its passphrase if prompted, then check my launcher shortcut and permissions. [Raycast import guide](https://manual.raycast.com/import-export)
