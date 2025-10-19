# 青梧创新智慧党建平台 — 打包与 CI

本仓库已配置 GitHub Actions，可在 Windows 与 macOS 云环境自动打包生成安装包，尽可能使用国内镜像。

## 文件结构
- `.github/workflows/pake.yml`：CI 工作流（Windows + macOS）
- `.cargo/config.toml`：Cargo 镜像配置（USTC crates，sparse）
- `README-mac.md`、`macos-build.sh`：本地 macOS 打包说明与脚本
- `.gitignore`：忽略清单

## 使用步骤
1. 将 `OIP-C.png`（你的 LOGO）复制到仓库根目录。
2. 初始化 Git 并推送到 GitHub：
   - 创建一个空仓库，例如 `qingwcx-pake`（或你喜欢的名称）。
   - 在本地执行：
     ```powershell
     git init
     git add -A
     git commit -m "chore: setup Pake CI for Windows/macOS"
     git branch -M main
     git remote add origin https://github.com/<your-account>/<your-repo>.git
     git push -u origin main
     ```
3. 进入 GitHub 仓库的 **Actions**，触发 “Build Pake App”。
4. 构建完成后，在 **Actions → Artifacts** 下载：
   - `windows-packages`：Windows 安装包与保留的独立 `exe`
   - `macos-packages`：macOS `.app`（如设置了 `PAKE_CREATE_APP=1`）或默认 DMG

## 说明
- 若仓库中不存在 `OIP-C.png`，工作流会自动不传 `--icon`，让 Pake 自行获取网站图标。
- 工作流环境变量已设置：
  - `npm_config_registry=https://registry.npmmirror.com`
  - `RUSTUP_DIST_SERVER=https://mirrors.ustc.edu.cn/rust-static`
  - `RUSTUP_UPDATE_ROOT=https://mirrors.ustc.edu.cn/rust-static/rustup`
  - `CARGO_HOME=${{ github.workspace }}/.cargo`
- macOS 本地打包可参考 `README-mac.md` 或执行 `macos-build.sh`。

## 常见问题
- 如果 Windows 本地打包提示缺少 `link.exe`，请安装 “Visual Studio Build Tools” 并勾选 C++ 生成工具与 Windows SDK。CI 的 `windows-latest` 运行器已具备。