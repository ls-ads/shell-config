# >>> kde-plasma migration 100 >>>
export PATH="$HOME/.local/bin:$PATH"
HISTFILE=~/.zsh_history; HISTSIZE=50000; SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE
source ~/.antidote/antidote.zsh
antidote load                      # reads ~/.zsh_plugins.txt
autoload -Uz compinit && compinit
# Windows starship embeds its own 'C:\Program Files\...\starship.exe' path, which MSYS2 zsh can't run;
# swap it for the bare command (it's on PATH).
eval "$(starship init zsh | sed "s/'[^']*starship\.exe'/starship/g")"
# <<< kde-plasma migration 100 <<<

# >>> windows (MSYS2) >>>
# Native ln -s symlinks (needs Developer Mode), even when not launched from WezTerm.
export MSYS=winsymlinks:nativestrict
export EDITOR=nvim
# <<< windows (MSYS2) <<<
