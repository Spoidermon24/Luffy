# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Shared command history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt SHARE_HISTORY EXTENDED_HISTORY HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_VERIFY

# Directory navigation
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'

# Completions and keyboard navigation
typeset -U fpath
fpath=(/opt/homebrew/share/zsh/site-functions ${fpath:#$HOME/.oh-my-zsh/*})
bindkey -e
zmodload zsh/complist
autoload -Uz compinit
compinit -i
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for seq in '^[[' '^[O'; do
  bindkey "${seq}A" up-line-or-beginning-search
  bindkey "${seq}B" down-line-or-beginning-search
  bindkey "${seq}C" forward-char
  bindkey "${seq}D" backward-char
done
unset seq
bindkey '^R' history-incremental-search-backward
bindkey '^I' expand-or-complete
bindkey '^[[Z' reverse-menu-complete

# Homebrew commands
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
    run_step "Updating Homebrew index..." brew update || {
        unfunction run_step
        return 1
    }

    # 2. Check for outdated packages
    local outdated_list
    outdated_list=$(brew outdated --greedy) || {
        unfunction run_step
        echo "❌ Failed to check for outdated packages." >&2
        return 1
    }
    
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
        brew upgrade --greedy || {
            echo "❌ Homebrew upgrade failed." >&2
            return 1
        }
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
    local upgrade_status=0
    brewup || upgrade_status=$?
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
    if (( upgrade_status != 0 )); then
        echo "❌ Maintenance incomplete. The update or upgrade step failed." >&2
        return "$upgrade_status"
    fi
    echo "🎉 SUCCESS: Complete Maintenance Routine Completed!"
}

# Added by Antigravity
export PATH="/Users/ankith/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity CLI installer
export PATH="/Users/ankith/.local/bin:$PATH"

# Prompt and inline suggestions
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
