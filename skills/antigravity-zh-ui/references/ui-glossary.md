# Antigravity 2.0 & IDE 界面中英对照完整字典

## 一、左侧主导航栏（Left-hand Sidebar）

| 英文界面原词 | 标准中文翻译 | 功能说明 |
| :--- | :--- | :--- |
| `New Conversation` | 新建对话 | 开启一个新的 AI 聊天与任务会话 |
| `Projects` / `Workspaces` | 项目 / 工作区 | 切换、添加或管理本地代码仓库与文件夹 |
| `Scheduled Tasks` / `Automations` | 定时任务 / 自动化 | 查看、创建和管理周期性（Cron）或延时后台自动化任务 |
| `Skills & Customizations` / `Customizations` | 技能与自定义（插件中心） | 查看和管理已安装的 Plugins（插件）、Skills（技能）、Rules（规则）和 MCP 服务 |
| `Marketplace` / `Plugins Manager` | 插件市场 / 插件管理器 | 浏览、搜索并一键安装官方或社区插件与第三方服务连接 |
| `Settings` | 设置 | 配置模型、执行权限、沙盒安全、外观与通知偏好 |

---

## 二、聊天主画布与输入区（Chat Canvas）

| 英文界面原词 | 标准中文翻译 | 功能说明 |
| :--- | :--- | :--- |
| `Model Selection` | 模型选择 | 切换当前对话使用的 Gemini 模型版本 |
| `/` (`Slash Commands`) | 斜杠命令 | 输入 `/` 唤起内置快捷工作流菜单 |
| `@` (`@ Mentions`) | `@` 引用上下文 | 输入 `@` 附加文件、目录、历史对话、终端会话、规则或 MCP 工具 |
| `Proceed` | 继续执行 / 批准方案 | 在计划产物（Plan Artifact）上点击以批准 AI 按计划开始执行 |
| `Allow` / `Allow Once` | 允许 / 仅本次允许 | 批准当前这一次终端命令、文件读写或网页访问请求 |
| `Always Allow` | 始终允许 | 允许本次操作并自动写入长期白名单 |
| `Deny` / `Reject` | 拒绝 | 拦截并取消该工具调用或代码修改 |
| `Stop` / `Cancel` | 停止 | 中断当前正在运行的 AI 回合 |

### 常用斜杠命令（Slash Commands）

| 命令 | 中文名称 | 适用场景 |
| :--- | :--- | :--- |
| `/plan` | 规划模式 | 复杂任务先生成分步方案，经你确认后再动手执行 |
| `/grill-me` | 深度需求访谈 | 让 AI 通过多轮提问帮你理清设计细节与边界条件 |
| `/browser` | 浏览器自动化 | 启动内置浏览器子智能体访问网页、点击填表或预览本地服务 |
| `/goal` | 持久目标模式 | 适合耗时较长的重度任务，AI 会持续推进并严格自检直到达成目标 |
| `/boost` | 深度增强模式 | 针对高难度编码或研究任务启用深度思考、多视角分析与严格验证 |
| `/teamwork` / `/swarm` | 多智能体协作 | 组建多个智能体分工并行处理大型项目 |
| `/schedule` / `/automation` | 定时与自动化 | 创建定时提醒或周期性自动运行的后台任务 |
| `/plugin` | 插件管理 | 安装、启停、卸载或打包创建自定义插件 |
| `/learn` | 经验记忆沉淀 | 将你在对话中纠正过的习惯或项目配置保存为持久化规则/技能 |
| `/compact` | 压缩上下文 | 当长对话占用过多上下文窗口时，自动总结压缩历史记录 |

---

## 三、右侧辅助面板（Auxiliary Side Pane）

| 英文界面原词 | 标准中文翻译 | 功能说明 |
| :--- | :--- | :--- |
| `Artifacts` | 产物与文档 | 查看 AI 生成的方案文档、分析报告及交互式 HTML 可视化面板 |
| `Files Changed` | 变更文件 | 查看当前会话新增、修改或删除的代码文件及 Diff 差异对比 |
| `Subagents` | 子智能体 | 查看后台并行运行的子智能体（如研究、浏览器、生图）实时状态 |
| `Background Tasks` | 后台任务 | 监控长耗时命令、开发服务器（Daemon）或定时器的运行输出 |
| `Terminals` | 终端 | 查看命令执行历史日志或手动输入终端指令 |
| `Browser` | 内置浏览器 | 查看浏览器子智能体正在操作的实时网页画面（遇到登录或支付时可在此手动接管） |

---

## 四、全局设置（Settings > Global Settings）

| 英文设置项 | 标准中文翻译 | 选项与说明 |
| :--- | :--- | :--- |
| `Model Selection` | 默认模型选择 | 选择全局默认使用的模型（如 Flash 速度快、Pro 推理强） |
| `Tool Execution Policy` | 工具/命令执行策略 | 控制 AI 运行终端命令前是否需要你审批：<br>• `always-proceed`（始终自动执行）<br>• `request-review`（执行前请求审查，推荐）<br>• `proceed-in-sandbox`（沙盒内自动执行，沙盒外需审批）<br>• `strict`（严格模式，每次均需审批） |
| `Terminal Sandbox` | 终端安全沙盒 | 开启后将 AI 执行的命令隔离在受限沙盒环境中，保护宿主机安全 |
| `Non-Workspace File Access` | 工作区外文件访问权限 | 控制 AI 能否读写当前项目文件夹以外的文件：`allow`（允许）/ `ask`（询问）/ `deny`（禁止） |
| `Internet Access Policy` | 联网访问策略 | 控制 AI 能否发起网络请求：`allow`（允许）/ `ask`（询问）/ `deny`（禁止） |
| `Permission Grants` | 已授权权限列表 | 查看或撤销已授予特定文件、命令或网址的长期允许/拒绝规则 |
| `Command Allowlist / Denylist` | 命令白名单 / 黑名单 | 指定始终免审放行或始终严禁执行的终端命令前缀 |
| `Browser Allowlist` | 浏览器域名白名单 | 管理允许内置浏览器自动访问的网站域名列表 |
| `Notifications` | 系统通知 | 开启或关闭任务完成、等待审批时的桌面弹窗提醒 |
| `Appearance` | 外观显示 | 切换主题模式（`Light` 浅色 / `Dark` 深色 / `System` 跟随系统）及对话区域宽度 |
| `App Settings` | 客户端系统设置 | 包含保持电脑唤醒（`Keep computer awake`）、后台驻留（`Run in background`）与自动检查更新（`Auto-check for updates`） |

---

## 五、项目级覆盖设置（Project-Level Settings）

当打开特定项目时，可在项目设置中单独覆盖全局策略（优先级高于全局设置）：

| 英文设置项 | 标准中文翻译 | 功能说明 |
| :--- | :--- | :--- |
| `Auto-Execution Policy` | 项目自动执行策略 | 单独为当前项目指定命令审批等级 |
| `Sandbox Mode` | 项目沙盒开关 | 单独为当前项目开启或关闭终端沙盒 |
| `File Access Policy` | 项目文件访问策略 | 单独控制该项目会话访问工作区外文件的权限 |
| `Internet Access Policy` | 项目联网策略 | 单独控制该项目会话的网络访问权限 |
| `Permission Grants` | 项目专属授权列表 | 仅在当前项目工作区内生效的命令/路径授权记录 |

---

## 六、Antigravity IDE（VS Code 版专属界面术语）

| 英文界面原词 | 标准中文翻译 | 快捷键 / 说明 |
| :--- | :--- | :--- |
| `Configure Display Language` | 配置显示语言 | 按 `Ctrl+Shift+P` 输入该命令可安装简体中文语言包将 IDE 原生界面切换为中文 |
| `Antigravity Tab` / `Supercomplete` | 智能补全 / 超级多行补全 | 按 `Tab` 采纳光标补全、自动导包（`Tab to Import`）或跨位置跳转（`Tab to Jump`） |
| `Inline Command` | 行内指令编辑 | 选中代码按 `Ctrl+I`（macOS 为 `Cmd+I`）就地重构、加注释或生成代码 |
| `Sidebar Chat` | 侧边栏对话面板 | IDE 内置的智能体协作主面板 |
| `Inline Code Lenses` | 代码上方快捷操作透镜 | 函数/类上方浮现的 `Refactor`（重构）、`Write Tests`（写测试）、`Explain Code`（解释代码）按钮 |
| `Visual Diff Overlays` | 可视化差异对比层 | 编辑器内红绿对比展示 AI 修改建议，可就地点击 `Accept`（接受）或 `Reject`（拒绝） |
