# 决策记录

新的在最上面。

## 已定
- **2026-12-15** · 统一认证用 **auth-center**（Rust + Axum，OIDC），不使用 `ledger/auth/`。原因：与个人站分支里的既有规划一致。
- **2026-12-15** · `ledger` 保持独立的账单/理财分析模块，与个人站内置的轻量生活账本并存，分工待定。
- **2026-12-15** · 核心工作分支是 `codex/personal-workstation`；`main`（旧版自习室 + ai-context）已合入该分支，之后以该分支为主线。
- **2026-12-15** · 产品愿景：学习状态与管理、小游戏、AI 短剧视频播放、个人账单管理、理财知识学习与状态管理于一体（见 PRODUCT.md）。
- **2026-12-15** · 以 `about-me` 作为枢纽 repo，产品级 AI 上下文放 `ai-context/`；入口为 `AGENTS.md`，`CLAUDE.md` 只 `@AGENTS.md`。
- **2026-12-15** · LearnTogether 改名 about-me（repo、目录、服务名 `about-me-backend`、服务器路径 `/opt/about-me`、环境变量 `ABOUT_ME_ROOT`）。个人站的浏览器 localStorage 键 `learntogether-ledger-preview-v1` 保留旧名，避免丢失预览账本数据。
- video-player、auth-center 各为独立 repo，目前为空。

## 待定
- ledger 与个人站生活账本的分工；ledger 是否并入。
- 个人站正式名称（原型「自习室」）；小游戏中文名：repo 实际为《云隐修仙录》，工作站文档写的是「云影修仙」，需核对统一。
- 旧版自习室的下线与部署方式；`deploy.sh` 现要求在 `main`、构建旧前端，需随主线调整。
- 各模块如何校验 auth-center 的 token；个人站访问保护方案。
