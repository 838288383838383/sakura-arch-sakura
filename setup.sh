# 🌸 Arch-Sakura Setup Script
#!/bin/bash
set -e

echo "🌸 Setting up Arch-Sakura..."

# Install packages
pacman -Syu --noconfirm
pacman -S --noconfirm \
    base-devel git curl wget \
    nodejs npm python python-pip \
    vim neovim \
    htop tmux tree \
    ripgrep fd fzf bat \
    zoxide \
    zip unzip p7zip \
    gh \
    neofetch figlet \
    go rust

# Sakura bashrc
cat > ~/.bashrc << 'BASHEOF'
# 🌸 Sakura Bash Config
PS1='\[\e[38;5;213m\]🌸 \[\e[38;5;206m\]\u\[\e[38;5;251m\]@\[\e[38;5;213m\]\h\[\e[38;5;251m\]:\[\e[38;5;141m\]\w\[\e[38;5;251m\]\$ \[\e[0m\]'

alias ls='ls --color=auto'
alias ll='ls -la --color=auto'
alias cat='bat --paging=never'
alias find='fd'
alias grep='rg'
alias cd='z'
alias sak='sakura'

# Sakura art
sakura-art() {
    echo ""
    echo "    🌸🌸🌸🌸🌸🌸🌸🌸"
    echo "   🌸  Arch-Sakura  🌸"
    echo "    🌸🌸🌸🌸🌸🌸🌸🌸"
    echo "     |||||||||||||"
    echo ""
}

# Zoxide
eval "$(zoxide init bash)"

# FZF
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --color=bg+:#3b254f,bg:#1a1a2e,spinner:#FF69B4,hl:#FF1493,fg:#FFB7C5,pointer:#FF69B4'

echo -e "\e[38;5;213m  🌸 Welcome to Arch-Sakura!\e[0m"
BASHEOF

# Tmux
cat > ~/.tmux.conf << 'TMUXEOF'
set -g status-style 'bg=#1a1a2e fg=#FFB7C5'
set -g status-left '#[fg=#FF1493]🌸 Arch-Sakura '
set -g pane-border-style 'fg=#C71585'
set -g pane-active-border-style 'fg=#FF69B4'
TMUXEOF

# Git config
git config --global core.editor "nvim"
git config --global init.defaultBranch main

# MOTD
cat > /etc/motd << 'MOTDEOF'

    🌸🌸🌸🌸🌸🌸🌸🌸🌸🌸
   🌸  A R C H - S A K U R A  🌸
    🌸🌸🌸🌸🌸🌸🌸🌸🌸🌸

  📦 Rolling release
  🎨 Cherry Blossom Edition

MOTDEOF

echo "🌸 Arch-Sakura setup complete!"
