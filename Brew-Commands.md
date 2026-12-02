# Brew Cheat List

![Homebrew cheatsheet](https://github.com/user-attachments/assets/2b8325d6-bf7d-4992-b4a8-b21b5fb9287f)

## Help and Search

| What I want to do | Command |
| --- | --- |
| Check Homebrew's version | `brew --version` |
| Get help for a command | `brew help install` |
| Check the installation | `brew doctor` |
| See Homebrew's configuration | `brew config` |
| Find a package | `brew search <name>` |
| Find desktop apps only | `brew search --cask <name>` |
| See package details and install instructions | `brew info <name>` |
| See a package's install date and versions | `brew info <name>` and `brew list --versions <name>` |

## Install, Reinstall, and Remove

| What I want to do | Formulae | Casks |
| --- | --- | --- |
| List installed packages | `brew list --formula` | `brew list --cask --full-name` |
| Install | `brew install <formula>` | `brew install --cask <cask>` |
| Download without installing | `brew fetch <formula>` | `brew fetch --cask <cask>` |
| Reinstall | `brew reinstall <formula>` | `brew reinstall --cask <cask>` |
| Remove | `brew uninstall <formula>` | `brew uninstall --cask <cask>` |

* Adopt an existing app when the cask supports it with `brew install --cask --adopt <cask>`.
* Use `brew uninstall --cask <cask>` for ordinary app removal. Add `--zap` only when I also want to remove the user files listed by the cask, which can include settings, profiles, or shared data.
* Use `brew list --formula --installed-on-request` for the formulae marked as manually installed. `brew leaves --installed-on-request` narrows the list to packages no other installed formula or cask depends on.
* Check what a formula needs with `brew deps --tree <formula>`. Check which installed packages use it with `brew uses --installed <formula>`.

## Updates and Version Pins

| What I want to do | Command |
| --- | --- |
| Refresh Homebrew and its package metadata | `brew update` |
| See which installed packages have updates | `brew outdated` |
| Include self-updating casks in the check | `brew outdated --cask --greedy` |
| Upgrade all eligible packages | `brew upgrade` |
| Upgrade one command-line tool | `brew upgrade --formula <formula>` |
| Upgrade one desktop app | `brew upgrade --cask <cask>` |
| Hold a formula at its current version | `brew pin <formula>` |
| Show pinned formulae | `brew list --pinned` |
| Allow the formula to upgrade again | `brew unpin <formula>` |

## Taps and Package Sources

| What I want to do | Command |
| --- | --- |
| List my taps | `brew tap` |
| See what a tap provides | `brew tap-info <owner/repo>` |
| Add a tap | `brew tap <owner/repo>` |
| Add a tap from a specific URL | `brew tap <owner/repo> <git-url>` |
| Install a named cask from its developer's tap | `brew install --cask <owner/repo/cask>` |
| Trust a single cask from a previously added tap | `brew trust --cask <owner/repo/cask>` |
| Remove an unused tap | `brew untap <owner/repo>` |

## Services

* See Homebrew-managed background services with `brew services list`.
* Start a service now and at login with `brew services start <formula>`.
* Restart it with `brew services restart <formula>`.
* Stop it and remove it from login with `brew services stop <formula>`.

## Brewfile

To capture the installed package setup in a separate file, then check or restore it later:

```sh
brew bundle dump --file=./Brewfile
brew bundle check --no-upgrade --file=./Brewfile
brew bundle install --no-upgrade --file=./Brewfile
```

Review the file before restoring it. A Brewfile records install sources and package names. For my curated lists, see [Apps](Apps.md) and [Brew Formulae](Brew-Formulae.md).

## Cleanup

| What I want to do | Command |
| --- | --- |
| Find Homebrew's download cache | `brew --cache` |
| Preview cleanup of old versions and downloads | `brew cleanup --dry-run` |
| Clean up one package | `brew cleanup <package>` |
| Clean up all eligible downloads and versions | `brew cleanup` |
| Preview orphaned dependencies | `brew autoremove --dry-run` |
| Remove orphaned dependencies after reviewing them | `brew autoremove` |

[Homebrew command reference](https://docs.brew.sh/Manpage) · [Homebrew Bundle guide](https://docs.brew.sh/Brew-Bundle-and-Brewfile) · [Homebrew uninstall instructions](https://github.com/Homebrew/install#uninstall-homebrew)
