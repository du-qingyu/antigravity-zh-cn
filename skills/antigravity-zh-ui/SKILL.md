---
name: antigravity-zh-ui
description: >-
  Antigravity 英文界面实时中文化翻译、中英术语对照导航与交互式中文界面速查面板生成技能。
  当用户询问 Antigravity（桌面端 App 或 IDE）的英文菜单、按钮、设置项、权限策略、斜杠命令含义，
  发送 Antigravity 界面截图要求翻译解释，或要求打开“中文界面速查面板 / 设置对照表”时激活此技能。
---

# Antigravity 界面中英对照与导航技能 (`antigravity-zh-ui`)

本技能用于在 Antigravity 原生英文界面环境下，为用户提供精准的中文界面翻译、菜单定位指引以及交互式可视化中文速查面板。

## 工作流步骤

### 1. 查阅权威界面中英术语表
在回答任何关于 Antigravity 菜单、设置项、面板或快捷操作的翻译与路径问题前，先读取术语字典：
- [references/ui-glossary.md](./references/ui-glossary.md)

在指引用户操作时，始终保留英文界面原词并在括号内附上标准中文译名，并用 `>` 表示层级路径，例如：
`Settings`（设置）> `Global Settings`（全局设置）> `Tool Execution Policy`（工具执行策略）> `request-review`（执行前请求人工审查）。

### 2. 界面截图逐项翻译（当用户发送截图时）
如果用户上传了 Antigravity 客户端、设置页或权限确认弹窗的截图：
1. 按照**从左到右、从上到下**的视觉分区（如左侧导航栏、顶部标题栏、主设置区、底部操作按钮）拆解图中的所有英文控件。
2. 用清晰的 Markdown 表格列出：**`英文原文` | `中文翻译` | `功能作用与推荐设置`**。
3. 如果截图中包含权限拦截或确认按钮（如 `Allow once` / `Always allow` / `Deny`），明确提示点击每个按钮后的安全影响。

### 3. 生成交互式「中文界面速查面板」（当用户需要可视化对照表时）
当用户请求“打开中文界面速查面板”、“给我一个中文界面地图”或希望浏览全部菜单翻译时：
1. 读取可视化模板 [resources/ui-guide-template.html](./resources/ui-guide-template.html)。
2. 使用原生 `write_file` 工具将其写入当前会话的 `<Artifact Directory Path>/antigravity_zh_ui_guide.html`，并必须传入 `ArtifactMetadata`（设置 `UserFacing: true`、`RequestFeedback: false`）。
3. 由于该面板包含完整搜索框、多分区标签页与详细列表（高度 `> 450px`），**作为独立侧边栏产物（Standalone Artifact）交付**，在回复中使用 `[antigravity_zh_ui_guide.html](file:///...)` 链接引导用户在右侧面板打开对照查看，不要使用内联 `<agent-embed>` 以免高度被裁剪。
