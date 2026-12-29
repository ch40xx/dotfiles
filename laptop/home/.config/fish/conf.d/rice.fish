# Workflow extras; each part switches on once its tool is installed.
if status is-interactive
    command -q zoxide; and zoxide init fish | source
    test "$TERM" != linux; and command -q starship; and starship init fish | source
    command -q direnv; and direnv hook fish | source
    abbr -a v nvim
    abbr -a lg lazygit
    # Ctrl+R history, Ctrl+T files, Alt+C cd
    command -q fzf; and fzf --fish | source
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    abbr -a cc claude
    abbr -a ccc 'claude --continue'
    abbr -a ccr 'claude --resume'
    abbr -a t dive
    abbr -a g git
    abbr -a gs 'git status -sb'
    abbr -a gd 'git diff'
    abbr -a gl 'git log --oneline --graph -20'
    abbr -a uvr 'uv run'
    
end
