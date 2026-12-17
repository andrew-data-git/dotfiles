# treesitter cli, and brew path
export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/Cellar/tree-sitter-cli/0.26.3/bin/tree-sitter/bin:$PATH"

# autocompletion
autoload -Uz compinit
compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# colour the prompt
autoload -Uz colors
colors
PROMPT='%F{cyan}%n@%m%f %F{yellow}%~%f %F{green}>%f '

# use zoxide (cd => z for most used directories)
eval "$(zoxide init zsh)"

# eza configs (improved ls)
alias ls="eza"
alias ll="eza -l"
alias la="eza -la"

# fastfetch
fastfetch -c ~/.dotfiles/fastfetch.jsonc --logo minimal

# starship configs (modern shell styler)
eval "$(starship init zsh)"


# Added by Antigravity CLI installer
export PATH="/Users/andrew.rowley/.local/bin:$PATH"
