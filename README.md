<div align="center">
  <img src="assets/logo.svg" width="96" height="96" alt="Antigravity 简体中文助手 Logo" />
  <h1>Antigravity 简体中文助手 (<code>antigravity-zh-cn</code>)</h1>
  <p>为 <strong>Google Antigravity 2.0 桌面端</strong>、<strong>Antigravity CLI</strong> 与 <strong>Antigravity IDE</strong> 打造的全局简体中文交互与界面中英实时对照插件。</p>
  <p>
    <img src="https://img.shields.io/badge/Antigravity-Plugin%20v1.0.0-2563EB" alt="Plugin Version" />
    <img src="https://img.shields.io/badge/Language-%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-4F46E5" alt="Simplified Chinese" />
    <img src="https://img.shields.io/badge/License-MIT-10B981" alt="MIT License" />
  </p>
</div>

---

## 背景与核心功能

由于 Google Antigravity 2.0 独立桌面客户端目前原生界面为英文，本插件在不篡改、不破坏宿主客户端签名与自动更新的前提下，通过官方 **Plugin（Global Rules + Skills + Generative UI）** 机制提供完整的中文使用体验：

1. **全局常驻简体中文输出（`rules/AGENTS.md`）**
   - 启用插件后自动全局生效，无需每次重复提醒“请用中文回答”。
   - 所有对话回复、实时任务步骤清单（Steps）、Markdown 产物文档（Artifacts）及交互式 HTML 可视化微件（Generative UI）全部默认使用简体中文。
2. **英文界面自动双语对照标注**
   - 每当 AI 指引你操作客户端菜单、侧边栏、设置项或审批按钮时，自动采用 **`English Label`（中文翻译）** 格式（例如：`Settings`（设置）> `Tool Execution Policy`（工具执行策略）> `request-review`（执行前请求审查）），在英文界面中也能秒速定位。
3. **截图逐项翻译导航（`/antigravity-zh-ui`）**
   - 遇到任何看不懂的设置页、权限弹窗或功能面板，直接截图发到聊天框，自动按视觉分区逐项输出中文翻译、作用解释与推荐配置。
4. **交互式「中文界面速查面板」（Generative UI）**
   - 随时在对话中输入“打开 Antigravity 中文界面速查面板”或调用 `/antigravity-zh-ui`，即可在右侧 `Artifacts`（产物面板）打开支持实时关键词搜索与分区筛选的完整界面字典（涵盖左侧导航栏、斜杠命令、右侧辅助面板、全局/项目安全策略与 IDE 快捷键）。

---

## 快速安装

### 方式一：通过 Antigravity CLI 一键从 GitHub 安装（推荐）

```bash
agy plugin install https://github.com/du-qingyu/antigravity-zh-cn
```

或在交互式终端会话中输入：

```text
/plugin install < local-path-to-antigravity-zh-cn >
```

### 方式二：Windows PowerShell 一键安装（无需 `agy` CLI）

克隆或下载本仓库后，在仓库根目录运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### 方式三：macOS / Linux 一键安装

```bash
bash ./scripts/install.sh
```

### 方式四：手动放入全局或项目插件目录

将本仓库文件夹重命名为 `antigravity-zh-cn`，放入以下任一路径即可被 Antigravity 自动识别并启用：

- **全局生效（所有项目）**：`~/.gemini/config/plugins/antigravity-zh-cn/`（Windows 为 `%USERPROFILE%\.gemini\config\plugins\antigravity-zh-cn\`）
- **仅当前项目生效**：`<项目根目录>/.agents/plugins/antigravity-zh-cn/`

安装完成后，打开客户端左侧栏 **`Customizations`**（自定义与插件）> **`Installed`**（已安装），即可看到 **Antigravity 简体中文助手** 处于启用状态。

---

## 使用示例

安装并启用后，直接在对话中尝试以下指令（也可在插件详情页直接点击顶部的推荐提示词卡片）：

- **唤出交互式速查字典**：
  > 打开 Antigravity 全中文界面与设置速查面板
- **设置项逐条详解**：
  > 帮我把 `Settings` 里的所有英文安全策略和沙盒选项用中文解释一遍，并给出推荐配置
- **界面截图翻译**：
  > *(直接粘贴或拖拽一张 Antigravity 界面截图)* 把这张图里的每个英文按钮和开关翻译成中文
- **显式调用技能斜杠命令**：
  > `/antigravity-zh-ui`

---

## 仓库目录结构

```text
antigravity-zh-cn/
├── plugin.json                                     # Antigravity 插件标准清单文件
├── README.md                                       # 插件说明与安装指南
├── LICENSE                                         # MIT 开源许可证
├── assets/
│   └── logo.svg                                    # 插件高清自适应矢量图标
├── rules/
│   └── AGENTS.md                                   # 全局常驻简体中文与界面双语标注规则
├── skills/
│   └── antigravity-zh-ui/
│       ├── SKILL.md                                # 界面翻译与导航核心工作流指令
│       ├── references/
│       │   └── ui-glossary.md                      # Antigravity 2.0 & IDE 权威界面中英术语全集
│       └── resources/
│           └── ui-guide-template.html              # 交互式中文界面速查面板（Generative UI 模板）
└── scripts/
    ├── install.ps1                                 # Windows 一键全局安装脚本
    └── install.sh                                  # macOS / Linux 一键全局安装脚本
```

---

## 本地校验（开发者）

如果你安装了 Antigravity CLI，可在修改后运行官方严格校验：

```bash
agy plugin validate --strict .
```

## 开源协议

本项目基于 [MIT License](./LICENSE) 开源，欢迎提交 Issue 与 Pull Request 补充最新版 Antigravity 界面词条。
