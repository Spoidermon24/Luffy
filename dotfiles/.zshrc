# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias brewmine='
echo "== Formulae ($(brew leaves | wc -l | tr -d " ")) ==";
brew leaves | sort | column;
echo "";
echo "== Casks ($(brew list --cask | wc -l | tr -d " ")) ==";
brew list --cask | sort | column
'

# Deep-clean Homebrew download cache and old versions
brewclean() {
    run_step() {
        local step_name="$1"
        shift
        if "$@" >/dev/null 2>&1; then
            printf "%-40s \033[32m✓\033[0m\n" "$step_name"
            return 0
        else
            printf "%-40s \033[31m✗\033[0m\n" "$step_name"
            return 1
        fi
    }

    echo "Initializing clean..."
    
    # 1. Prune untracked/old files in Homebrew
    run_step "Pruning old downloads..." brew cleanup --prune=all -s
    
    # 2. Clear downloads and cask installer caches
    local cache_dir
    cache_dir=$(brew --cache 2>/dev/null)
    run_step "Wiping download cache..." sh -c 'if [[ -d "$1" ]]; then rm -rf "$1/downloads" "$1/Cask"; fi' _ "$cache_dir"
    
    # 3. Clear logs
    run_step "Clearing Homebrew logs..." rm -rf "$HOME/Library/Logs/Homebrew"
    
    unfunction run_step
    echo ""
    echo "✨ SUCCESS: Homebrew Clean Completed!"
}

# Update Homebrew, check and print outdated packages, and upgrade all packages (including greedy casks)
brewup() {
    run_step() {
        local step_name="$1"
        shift
        if "$@" >/dev/null 2>&1; then
            printf "%-40s \033[32m✓\033[0m\n" "$step_name"
            return 0
        else
            printf "%-40s \033[31m✗\033[0m\n" "$step_name"
            return 1
        fi
    }

    echo "Initializing upgrade..."

    # 1. Update Homebrew definitions
    run_step "Updating Homebrew index..." brew update

    # 2. Check for outdated packages
    local outdated_list
    outdated_list=$(brew outdated 2>/dev/null)
    
    if [[ -n "$outdated_list" ]]; then
        printf "%-40s \033[32m✓\033[0m\n" "Checking for outdated packages..."
        echo ""
        echo "📦 Outdated packages found:"
        echo "$outdated_list" | sed 's/^/  - /'
        echo ""
        
        # 3. Upgrade all outdated packages (Verbose stream to show progress, speed, and caveats)
        echo "🚀 Upgrading all packages..."
        echo ""
        unfunction run_step
        brew upgrade --greedy
    else
        printf "%-40s \033[32m✓\033[0m\n" "Checking for outdated packages..."
        printf "%-40s \033[32m✓\033[0m\n" "Upgrading all packages..."
        echo ""
        echo "✨ Everything is already up-to-date!"
        unfunction run_step
        return 0
    fi

    echo ""
    echo "✨ SUCCESS: Homebrew Upgrade Completed!"
}

# Run complete maintenance routine: clean -> upgrade -> clean -> doctor
brewmaintain() {
    echo "🚀 Starting Homebrew Maintenance Routine..."
    echo ""
    
    # 1. Pre-upgrade clean
    brewclean
    echo ""
    
    # 2. Upgrade all packages
    brewup
    echo ""
    
    # 3. Post-upgrade clean (removes newly downloaded installers)
    brewclean
    echo ""
    
    # 4. Run doctor diagnostics
    echo "Running system diagnostics..."
    
    local doctor_out
    doctor_out=$(brew doctor 2>&1)
    local doctor_status=$?
    
    if [[ $doctor_status -eq 0 ]]; then
        printf "%-40s \033[32m✓\033[0m\n" "Running Homebrew doctor..."
        echo ""
        echo "✨ Homebrew is in perfect health!"
    else
        printf "%-40s \033[31m✗\033[0m\n" "Running Homebrew doctor..."
        echo ""
        echo "⚠️  Doctor warnings/suggestions found:"
        echo "$doctor_out" | sed 's/^/  /'
    fi
    
    echo ""
    echo "🎉 SUCCESS: Complete Maintenance Routine Completed!"
}



# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && . "/opt/homebrew/opt/nvm/nvm.sh"

alias brew='env PATH="${PATH//$(pyenv root)\/shims:/}" brew'

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

export LDFLAGS="-L/opt/homebrew/opt/zlib/lib"
export CPPFLAGS="-I/opt/homebrew/opt/zlib/include ${CPPFLAGS:-}"
export PKG_CONFIG_PATH="/opt/homebrew/opt/zlib/lib/pkgconfig"

export CPPFLAGS="-I/opt/homebrew/opt/openjdk/include ${CPPFLAGS:-}"

# this must be at the end
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"