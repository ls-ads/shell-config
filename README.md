# shell-config

Cross-platform Catppuccin Mocha shell configuration (PowerShell 7, zsh, and Starship).

## Contents

- `powershell/Microsoft.PowerShell_profile.ps1` — PowerShell 7 profile (Emacs PSReadLine bindings, inline history predictions, Catppuccin Mocha syntax highlighting, cached Starship init)
- `zsh/.zshrc` — zsh configuration (Antidote plugins, shared history, Starship init, MSYS2 Windows support)
- `zsh/.zsh_plugins.txt` — Antidote plugin list (completions, autosuggestions, Catppuccin Mocha syntax highlighting)
- `starship/starship.toml` — Restrained Catppuccin Mocha Starship prompt

## Symlink Setup (Windows)

```powershell
New-Item -ItemType SymbolicLink -Force -Path "$PROFILE" -Target "$HOME\Projects\shell-config\powershell\Microsoft.PowerShell_profile.ps1"
New-Item -ItemType SymbolicLink -Force -Path "$HOME\.zshrc" -Target "$HOME\Projects\shell-config\zsh\.zshrc"
New-Item -ItemType SymbolicLink -Force -Path "$HOME\.zsh_plugins.txt" -Target "$HOME\Projects\shell-config\zsh\.zsh_plugins.txt"
New-Item -ItemType SymbolicLink -Force -Path "$HOME\.config\starship.toml" -Target "$HOME\Projects\shell-config\starship\starship.toml"
```
