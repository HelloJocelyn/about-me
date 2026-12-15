# Repo 地图

| Repo | Remote | 职责 | 技术栈 | 状态 |
|------|--------|------|--------|------|
| **about-me**（枢纽） | https://github.com/HelloJocelyn/about-me.git | **个人工作站**（学习、生活账本、投资学习、放映/游戏入口）+ 旧版自习室 + 产品级 AI 上下文。原名 LearnTogether | Vite（首页 HTML，后续迁 React+TS）；Go `net/http`（`workstation-backend/`，计划 SQLite）；旧版 FastAPI + SQLite + LiveKit | 个人站：原型已迁入、后端仅健康检查。旧版：已实现。核心分支 `codex/personal-workstation` |
| **video-player** | https://github.com/HelloJocelyn/video-player.git | AI 短剧视频播放（公开站 + 受保护发布后台） | React + Vite + TS；Go + SQLite；对象存储/托管视频 | 空 repo |
| **mini-games** | https://github.com/HelloJocelyn/mini-games.git | 静态网页小游戏《云隐修仙录》 | 纯静态 HTML/JS/CSS（`dist/`），PWA；OpenAI 托管 | 网页版可玩 |
| **auth-center** | https://github.com/HelloJocelyn/auth-center.git | 统一认证中心（OIDC 授权码 + PKCE），为已注册应用提供统一登录 | Rust + Axum + Tokio，成熟 OIDC 实现 | 空 repo |
| **ledger** | https://github.com/HelloJocelyn/ledger.git | 个人账单与理财分析（LedgerX）：截图导入记账、消费/收入分析；另含行情/财报/市场洞察实验模块 | Spring Boot（Gradle 多模块）；Next.js；Rust 分析服务；MySQL/Postgres | 开发中 |

详细摘要：[about-me](repos/about-me.md) · [video-player](repos/video-player.md) · [mini-games](repos/mini-games.md) · [auth-center](repos/auth-center.md) · [ledger](repos/ledger.md)

## 注意
- 各 repo 当前**互相独立**：无共享代码、认证、数据库。
- 本 repo 原名 LearnTogether（2026-12 改名 about-me）；外部文档/历史提交里的旧名即指本应用。
- ledger 自带的 `auth/`（Spring Boot）**不是**产品统一认证；统一认证是 auth-center。
- ledger 与个人站内置的"生活账本"功能有重叠，分工待定（见 DECISIONS.md）。
