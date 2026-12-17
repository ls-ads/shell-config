# PowerShell 7 profile — Windows replacement for the kde-plasma zsh setup.
# zsh-autosuggestions  -> PSReadLine history predictions (inline, accept with Right/End)
# zsh-syntax-highlighting (Catppuccin Mocha) -> PSReadLine token colours below
# starship (clean Catppuccin Mocha prompt) -> same ~/.config/starship.toml

$env:EDITOR = 'nvim'

# --- PSReadLine: emacs keys like zsh, menu completion on Tab, history-based suggestions
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineOption -MaximumHistoryCount 50000 -HistoryNoDuplicates -HistorySearchCursorMovesToEnd
# (predictions need a real VT console; skip quietly when output is redirected)
try { Set-PSReadLineOption -PredictionSource History -PredictionViewStyle InlineView -ErrorAction Stop } catch { }
Set-PSReadLineOption -BellStyle None
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# --- Catppuccin Mocha syntax colours
function Get-MochaFg([string]$hex) { $r=[Convert]::ToInt32($hex.Substring(1,2),16); $g=[Convert]::ToInt32($hex.Substring(3,2),16); $b=[Convert]::ToInt32($hex.Substring(5,2),16); "`e[38;2;${r};${g};${b}m" }
function Get-MochaBg([string]$hex) { $r=[Convert]::ToInt32($hex.Substring(1,2),16); $g=[Convert]::ToInt32($hex.Substring(3,2),16); $b=[Convert]::ToInt32($hex.Substring(5,2),16); "`e[48;2;${r};${g};${b}m" }
Set-PSReadLineOption -Colors @{
  Command                = Get-MochaFg '#89b4fa'  # blue
  Parameter              = Get-MochaFg '#f5c2e7'  # pink
  String                 = Get-MochaFg '#a6e3a1'  # green
  Number                 = Get-MochaFg '#fab387'  # peach
  Operator               = Get-MochaFg '#89dceb'  # sky
  Keyword                = Get-MochaFg '#cba6f7'  # mauve
  Variable               = Get-MochaFg '#f38ba8'  # red
  Type                   = Get-MochaFg '#f9e2af'  # yellow
  Member                 = Get-MochaFg '#b4befe'  # lavender
  Comment                = Get-MochaFg '#6c7086'  # overlay0
  Default                = Get-MochaFg '#cdd6f4'  # text
  Error                  = Get-MochaFg '#f38ba8'  # red
  Emphasis               = Get-MochaFg '#f38ba8'  # red
  ContinuationPrompt     = Get-MochaFg '#94e2d5'  # teal
  InlinePrediction       = Get-MochaFg '#6c7086'  # overlay0 (ghost text)
  ListPrediction         = Get-MochaFg '#cba6f7'  # mauve
  Selection              = Get-MochaBg '#45475a'  # surface1
}
Remove-Item Function:\Get-MochaFg, Function:\Get-MochaBg

# --- Prompt: starship, with its init script cached (regenerated when starship.exe changes).
# Resolve it as an Application only: a failed bare-name lookup makes pwsh scan every module (seconds).
$starship = (Get-Command starship -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1).Source
if (-not $starship -and (Test-Path 'C:\Program Files\starship\bin\starship.exe')) { $starship = 'C:\Program Files\starship\bin\starship.exe' }
if ($starship) {
  $cache = Join-Path $env:LOCALAPPDATA 'starship\init.ps1'
  if (-not (Test-Path $cache) -or (Get-Item $cache).LastWriteTime -lt (Get-Item $starship).LastWriteTime) {
    New-Item -ItemType Directory -Force (Split-Path $cache) | Out-Null
    & $starship init powershell --print-full-init | Out-File $cache -Encoding utf8
  }
  . $cache
}
Remove-Variable starship, cache -ErrorAction SilentlyContinue
