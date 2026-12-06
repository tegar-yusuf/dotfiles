export ZSH="$HOME/.oh-my-zsh"

# Tema bira (menampilkan info git, path, waktu, dan status exit)
ZSH_THEME="bira"

# Plugin utama (zsh-syntax-highlighting sebaiknya diletakkan paling akhir)
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# --- Penyesuaian tambahan untuk Artix Linux ---
# Riwayat perintah
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS SHARE_HISTORY

# Alias berguna
alias ll='ls -lah --color=auto'
alias update='sudo pacman -Syu'
alias cd_code='cd /mnt/data/workspace/code'
alias venv='source .venv/bin/activate'
alias chromebook='TERM=xterm-256color ssh tegar@penguin'
alias cat='cat -n'


###################
##ALIAS QEMU KVM###
###################
alias vm-list='virsh -c qemu:///system list --all'
alias webserver-on='virsh -c qemu:///system start "web server"'
alias database-on='virsh -c qemu:///system start database'
alias webserver-off='virsh -c qemu:///system destroy "web server"'
alias database-off='virsh -c qemu:///system destroy database'

alias database='ssh database@192.168.100.202'
alias webserver='ssh webserver@192.168.100.201'

# opencode
export PATH=/home/waru/.opencode/bin:$PATH


# Added by Antigravity CLI installer
export PATH="/home/waru/.local/bin:$PATH"
