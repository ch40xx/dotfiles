# Commands to run in interactive sessions can go here
if status is-interactive
    # No greeting
    set fish_greeting

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end
    
    # Colors
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    set -gx EDITOR nvim
    set -gx VISUAL nvim
    # sesh's project list comes from zoxide, so it must actually be fed
    zoxide init fish | source
    # ctrl-r history, ctrl-t files, alt-c cd
    fzf --fish | source

    abbr -a v nvim
    abbr -a lg lazygit
    abbr -a cc claude
    abbr -a ccc 'claude --continue'
    abbr -a ccr 'claude --resume'
    abbr -a t 'sesh connect (sesh list --icons | fzf --ansi --no-sort)'
    abbr -a g git
    abbr -a gs 'git status -sb'
    abbr -a gd 'git diff'
    abbr -a gl 'git log --oneline --graph -20'
    abbr -a uvr 'uv run'

    # Aliases
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman
    alias q 'qs -c ii'
    if test "$TERM" != "linux"
        alias ls 'eza --icons=auto'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end
end
