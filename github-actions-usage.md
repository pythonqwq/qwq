# GitHub Actions 使用指南（云端构建 Pake 应用）

无需本地安装开发工具，直接在 GitHub 上构建 Windows 与 macOS 安装包。

## 快速步骤

### 1. 推送或创建仓库

- 若你已在本地初始化 Git（我们已完成），只需创建一个 GitHub 空仓库，然后执行：
  - `git remote add origin <你的仓库地址>`
  - `git push -u origin main`
- 或者 Fork 官方仓库：`https://github.com/tw93/Pake/fork`（两者均可，本仓库已内置同等工作流）。

### 2. 准备图标（可选）

- 将图标文件（例如 `OIP-C.png`）放在仓库根目录。
- 工作流表单的 `icon` 参数可填 `./OIP-C.png`。
- 若不填，工作流会尝试使用网站图标作为回退。

### 3. 运行工作流

1. 进入你仓库的 `Actions` 页面。
2. 选择 `Build App With Pake CLI`。
3. 点击右上角 `Run workflow`，填写表单参数（与 CLI 选项一致）：
   - `url`：`https://china.qingwcx.com`
   - `name`：`青梧创新智慧党建平台`
   - `icon`：`./OIP-C.png`（可选）
   - `installer_language`：`zh-CN`
   - `windows_targets`：`x64`（或 `arm64`）
   - `macos_targets`：`apple`（或 `universal`）
   - 其他开关：`keep_binary`、`show_system_tray`、`start_to_tray`、`wasm`、`incognito`、`multi_instance` 等按需选择。
4. 提交后，工作流会同时在 Windows 与 macOS Runner 上构建。

> 若使用官方仓库 Fork 的方式，表单项名称一致；本仓库工作流已默认通过国内镜像安装依赖。

### 4. 下载应用

- 绿色勾号表示构建成功。
- 点击最新一次工作流运行记录，进入详情页。
- 在 `Artifacts` 区域下载：
  - `windows-packages`（包含 `.exe` 安装器与独立二进制）
  - `macos-packages`（包含 `.dmg`，另附 `.app` 便于测试）

## 构建时间与缓存

- 首次运行：约 10–15 分钟（建立缓存）。
- 后续运行：约 5 分钟（命中缓存）。
- 缓存体量：完成时约 400–600MB。

## 常见问题

- 构建失败：
  - 先在工作流详情的右上角 `Re-run jobs` 重试。
  - 或清理缓存后重试（更稳定但耗时略长）。
- 图标未生效：
  - 确认 `icon` 路径正确且为本仓库内相对路径（如 `./OIP-C.png`）。
  - 若为空，将自动尝试网站图标（某些站点无标准图标可能失败）。
- Windows 安装器语言：
  - 在表单选择 `installer_language`，默认 `zh-CN`。
- 国内镜像：
  - 工作流已将 npm 与 Rust 源配置为国内镜像（`npmmirror`、`USTC`），无需手动设置。

## 链接

- CLI 文档（官方）：`https://github.com/tw93/Pake/blob/main/docs/cli-usage_CN.md`
- 高级用法：`https://github.com/tw93/Pake/blob/main/docs/advanced-usage_CN.md`
- 官方构建指引：`https://github.com/tw93/Pake/blob/main/docs/github-actions-usage.md`