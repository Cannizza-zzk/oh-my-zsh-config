#!/bin/bash

ZSH_CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# ────────────────────────────────
# 1. 安装 oh-my-zsh
# ────────────────────────────────
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo ">>> Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# ────────────────────────────────
# 2. 安装第三方插件
# ────────────────────────────────
THIRD_PARTY_PLUGINS=(
    "zsh-syntax-highlighting|https://github.com/zsh-users/zsh-syntax-highlighting"
    "zsh-autosuggestions|https://github.com/zsh-users/zsh-autosuggestions"
    "zsh-completions|https://github.com/zsh-users/zsh-completions"
    "zsh-history-substring-search|https://github.com/zsh-users/zsh-history-substring-search"
)

for entry in "${THIRD_PARTY_PLUGINS[@]}"; do
    name="${entry%%|*}"
    url="${entry##*|}"
    target="$ZSH_CUSTOM/plugins/$name"

    if [ ! -d "$target" ]; then
        echo ">>> Installing plugin: $name"
        git clone --depth=1 "$url" "$target"
    else
        echo ">>> Plugin already exists, skipping: $name"
    fi
done

# ────────────────────────────────
# 3. 创建软链接
# ────────────────────────────────
echo ">>> Linking config files..."
ln -sf "$ZSH_CONFIG_DIR/.zshrc"  "$HOME/.zshrc"
ln -sf "$ZSH_CONFIG_DIR/.zshenv" "$HOME/.zshenv"

# 同步自定义主题和插件
if [ -d "$ZSH_CONFIG_DIR/oh-my-zsh-custom" ]; then
    cp -r "$ZSH_CONFIG_DIR/oh-my-zsh-custom/." "$ZSH_CUSTOM/"
fi

# ────────────────────────────────
# 4. 切换默认 Shell
# ────────────────────────────────
if [ "$SHELL" != "$(which zsh)" ]; then
    echo ">>> Switching default shell to zsh..."
    # 确保 zsh 已注册到 /etc/shells
    grep -qx "$(which zsh)" /etc/shells || echo "$(which zsh)" | sudo tee -a /etc/shells
    chsh -s "$(which zsh)"
fi

echo ""
echo "✅ Done! Please restart your terminal or run: source ~/.zshrc"