#!/bin/bash

set -euo pipefail

# >>> Oh My Zsh System-Wide Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Fixes-and-Tweaks/Tweak-zsh.sh)"

# Install prerequisites
echo "Installing required packages..."
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('zsh' 'git')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"

# Clone Oh My Zsh globally (shallow clone for faster download and smaller footprint)
echo "Cloning Oh My Zsh into /opt/oh-my-zsh..."
if [ ! -d /opt/oh-my-zsh ]; then
    git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git /opt/oh-my-zsh
else
    echo "/opt/oh-my-zsh already exists. Skipping clone."
fi

# Create default .zshrc in /etc/skel
echo "Creating global .zshrc template for new users..."
tee /etc/skel/.zshrc > /dev/null <<'EOF'
export ZSH="/opt/oh-my-zsh"
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
mkdir -p "$ZSH_CACHE_DIR/completions"

ZSH_THEME="fino-time"
zstyle ':omz:update' mode disabled
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
EOF

# Ensure zsh is in /etc/shells
ZSH_PATH=$(command -v zsh)
echo "Ensuring $ZSH_PATH is listed in /etc/shells..."
touch /etc/shells
if ! grep -qxF "$ZSH_PATH" /etc/shells; then
    echo "$ZSH_PATH" | tee -a /etc/shells > /dev/null
else
    echo " - $ZSH_PATH already present in /etc/shells"
fi

# Set Zsh as default shell for new users
echo "Setting Zsh as the default shell for new users..."
useradd -D -s "$ZSH_PATH"

# Copy to existing users (UID >= 1000)
echo "Configuring existing users..."
while IFS=: read -r user _ uid _ _ user_home _; do
    if (( uid >= 1000 && uid < 65534 )) && [ -d "$user_home" ]; then
        if [ ! -f "$user_home/.zshrc" ]; then
            echo " - Setting up Oh My Zsh for $user"
            cp /etc/skel/.zshrc "$user_home/.zshrc"
            chown "$user:$(id -gn "$user")" "$user_home/.zshrc"
            usermod -s "$ZSH_PATH" "$user"
        else
            echo " - $user already has .zshrc — skipping"
        fi
    fi
done < /etc/passwd

echo "Oh My Zsh system-wide setup complete. Logout and log back in for changes to reflect."
