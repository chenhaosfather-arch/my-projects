# my-projects

个人常用开源项目、AI Agent Skills 导航清单与一键克隆/更新脚本。

> 说明：本仓库只保存**项目清单、文档和脚本**，不把第三方项目的源码直接嵌套提交进来（避免嵌套 `.git` 冲突）。通过下方的 `scripts/clone-projects.ps1`，可以把清单中的项目统一克隆或更新到 `Documents\GitHub\` 同级目录下，并在 GitHub Desktop 中统一管理。

## 已收录项目清单

| 分类 | 项目名称 | 仓库地址 | 用途简介 |
| :--- | :--- | :--- | :--- |
| Antigravity | `antigravity-context-viewer` | https://github.com/elviscjn-cjn/antigravity-context-viewer | Antigravity 上下文监控、Token 统计、简体中文与免 TUN 本地代理 |
| 工具 | `GitHubDesktop2Chinese` | https://github.com/cngege/GitHubDesktop2Chinese | GitHub Desktop 简体中文跨版本汉化工具 |

> 后续每新增一个要保留或常用的 GitHub 项目 / Skill，只需将其加入 [projects.json](./projects.json) 并更新上表即可。

## 快速使用

### 1. 克隆或更新清单中的全部项目
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\clone-projects.ps1
```

### 2. 指定本地代理克隆（未开全局 TUN 时）
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\clone-projects.ps1 -Proxy http://127.0.0.1:10808
```

### 3. 只克隆/更新某一个项目
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\clone-projects.ps1 -Name antigravity-context-viewer
```
