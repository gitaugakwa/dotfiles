# Homebrew
if test -x /home/linuxbrew/.linuxbrew/bin/brew
    /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end

if status is-interactive
    # Disable welcome message
    set -g fish_greeting

    # Prompt
    starship init fish | source

    # Directory navigation
    zoxide init --cmd cd fish | source

    # Fuzzy finder
    fzf --fish | source

    # Development environment
    if type -q mise
        mise activate fish | source
    end

    # Common abbreviations
    abbr -a gs 'git status'
    abbr -a gd 'git diff'
    abbr -a gl 'git log --oneline'
    abbr -a dc 'docker compose'
    abbr -a dcu 'docker compose up -d'
    abbr -a dcd 'docker compose down'
    abbr -a ll 'ls -lah'
end
