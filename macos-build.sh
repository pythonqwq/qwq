#!/usr/bin/env bash
set -euo pipefail

# 国内镜像
export npm_config_registry=https://registry.npmmirror.com
export RUSTUP_DIST_SERVER=https://mirrors.ustc.edu.cn/rust-static
export RUSTUP_UPDATE_ROOT=https://mirrors.ustc.edu.cn/rust-static/rustup

# 安装 Rust（若已安装则跳过）
if ! command -v rustup >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://mirrors.ustc.edu.cn/rustup/rustup-init.sh | sh -s -- -y
  source "$HOME/.cargo/env"
fi

rustup default stable
# 通用包（可选）
# rustup target add x86_64-apple-darwin aarch64-apple-darwin

# 安装 Pake（若已安装则跳过）
if ! command -v pake >/dev/null 2>&1; then
  npm i -g pake-cli
fi

ICON_PATH=${ICON_PATH:-"./OIP-C.png"}
APP_NAME="青梧创新智慧党建平台"

# 生成 .app 或 DMG
PAKE_CREATE_APP=1 pake https://china.qingwcx.com --name "$APP_NAME" \
  --icon "$ICON_PATH" --title "$APP_NAME" --targets apple

# 如需通用（Intel+Apple Silicon）版本：
# PAKE_CREATE_APP=1 pake https://china.qingwcx.com --name "$APP_NAME" \
#   --icon "$ICON_PATH" --title "$APP_NAME" --targets universal