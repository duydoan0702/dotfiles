# ---------- minimal zshrc: starship + autosuggest + syntax highlight ----------
export PATH="$HOME/.local/bin:$PATH"

# Starship prompt
eval "$(starship init zsh)"

# ---- zsh-syntax-highlighting colors (teal / soft red) ----
typeset -gA ZSH_HIGHLIGHT_STYLES

# Lệnh hợp lệ (command) -> xanh ngọc dịu
ZSH_HIGHLIGHT_STYLES[command]='fg=#5EEAD4'

# Builtin: cd, exit, export...
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#5EEAD4'

# Reserved words: if, then, fi, for...
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#5EEAD4'

# Precommand: sudo, setsid, env
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#5EEAD4'

# Function name
ZSH_HIGHLIGHT_STYLES[function]='fg=#5EEAD4'

# Lệnh sai/không tồn tại -> đỏ dịu
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FB7185'

# Option như -h, --help -> xanh nhạt
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#99F6E4'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#99F6E4'

# Quote / string -> màu kem dịu
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#FDEBD0'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#FDEBD0'

# Comment -> mờ
ZSH_HIGHLIGHT_STYLES[comment]='fg=#94A3B8'


# Completion (gợi ý tab hoàn chỉnh)
autoload -Uz compinit
compinit

# Autosuggestions (gợi ý mờ từ history)
if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Syntax highlighting (lệnh đúng xanh, sai đỏ) — PHẢI load CUỐI
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ===== Zsh history persistent =====
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY          # ghi thêm, không ghi đè
setopt SHARE_HISTORY           # nhiều terminal chung history
setopt INC_APPEND_HISTORY      # ghi ngay khi Enter
setopt HIST_IGNORE_DUPS        # bỏ lệnh trùng
setopt HIST_IGNORE_SPACE       # lệnh bắt đầu bằng space sẽ không lưu

# Show pokemon on terminal start (kitty / zsh)
if [[ -t 1 ]]; then
  pokemon-colorscripts -r
fi

# app
 alias gns3="QT_QPA_PLATFORM=xcb gns3"
