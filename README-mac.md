# macOS 打包指南（国内镜像）

本指南用于在 macOS 上为“青梧创新智慧党建平台”生成 `.dmg` 或 `.app` 包，全部配置为尽量走国内镜像。

## 环境要求
- Node.js ≥ 18（推荐 22）
- Rust ≥ 1.78（通过 rustup 安装）

## 步骤

1. 设置国内镜像并安装 Rust

```bash
export RUSTUP_DIST_SERVER=https://mirrors.ustc.edu.cn/rust-static
export RUSTUP_UPDATE_ROOT=https://mirrors.ustc.edu.cn/rust-static/rustup
curl --proto '=https' --tlsv1.2 -sSf https://mirrors.ustc.edu.cn/rustup/rustup-init.sh | sh -s -- -y
source "$HOME/.cargo/env"
rustup default stable
```

如需通用（Intel+Apple Silicon）包：
```bash
rustup target add x86_64-apple-darwin aarch64-apple-darwin
```

2. 安装 Pake 并使用国内 npm 镜像
```bash
npm config set registry https://registry.npmmirror.com
npm i -g pake-cli
```

3. 准备图标文件
- 将图标文件放在当前目录，命名为 `OIP-C.png`（或自行指定路径）。

4. 执行打包
- 生成可测试的 `.app`（避免交互）：
```bash
PAKE_CREATE_APP=1 pake https://china.qingwcx.com --name "青梧创新智慧党建平台" \
  --icon ./OIP-C.png --title "青梧创新智慧党建平台" --targets apple
```
- 生成通用（Intel+Apple Silicon）版本：
```bash
PAKE_CREATE_APP=1 pake https://china.qingwcx.com --name "青梧创新智慧党建平台" \
  --icon ./OIP-C.png --title "青梧创新智慧党建平台" --targets universal
```

5. 输出
- 打包结果默认在当前目录的 `packages/` 下。

## 备注
- Pake 在 macOS 上默认生成 DMG 安装包；设置 `PAKE_CREATE_APP=1` 可生成 `.app` 以便快速测试。
- 若网络受限，可继续配置 Cargo 使用 USTC crates 镜像（可选）：
  在 `~/.cargo/config.toml` 中写入：
  ```toml
  [source.crates-io]
  replace-with = "ustc"

  [source.ustc]
  registry = "sparse+https://mirrors.ustc.edu.cn/crates.io-index/"
  ```