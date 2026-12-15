# Repo 地图

| Repo | Remote | 一句话职责 | 技术栈 | 合并后角色（暂定） | 状态 |
|------|--------|-----------|--------|-------------------|------|
| **about-me**（本 repo，枢纽） | https://github.com/HelloJocelyn/about-me.git | 学习小组 web 应用：二维码加入、打卡、LiveKit 视频会议、成员、统计、学习目标；同时承载产品级 AI 上下文 | Vite + React + TS；FastAPI + SQLite；LiveKit；Docker/Nginx | **学习状态与管理**模块；可能同时是产品壳（待定） | 已实现（Lite 版 + 部分 Full 功能），曾名 LearnTogether |
| **ledger** | https://github.com/HelloJocelyn/ledger.git | 个人记账与资金分析（LedgerX）；另含支付 + 量化分析的设计与实验模块 | Java/Kotlin Spring Boot（Gradle 多模块）；Next.js 看板；Rust 分析服务；MySQL/Postgres | **个人账单管理**模块（另含 `auth/`，见下行）；其行情/财报/市场洞察部分支撑**理财状态管理** | 开发中，多个子模块处于不同阶段 |
| **mini-games** | https://github.com/HelloJocelyn/mini-games.git | 静态网页小游戏《云隐修仙录》（修仙合成、宗门悬赏、修炼地图） | 纯静态 HTML/JS/CSS（`dist/`），PWA；OpenAI 托管（`.openai/hosting.json`） | **小游戏**模块 | 可玩，持续迭代 |
| **video-player** | https://github.com/HelloJocelyn/video-player.git | AI 短剧视频播放 | 待定 | **AI 短剧视频播放**模块 | 空 repo（尚无代码，2026-12-15 创建） |
| **auth**（服务，尚未独立成 repo） | 现位于 `ledger/auth/`，remote 同 ledger | 统一认证服务：身份/OTP、注册、passkey、Bearer 会话、OAuth2 | Spring Boot / Gradle | **统一认证**，各模块共用 | 已有实现，尚未被其他模块接入；是否迁出为独立 repo 待定 |

详细摘要：[repos/about-me.md](repos/about-me.md) · [repos/ledger.md](repos/ledger.md) · [repos/mini-games.md](repos/mini-games.md) · [repos/video-player.md](repos/video-player.md)

## 注意
- 三个 repo 当前**互相独立**：无共享代码、无共享认证、数据库各自独立。
- 本 repo 的应用部分原名 LearnTogether（2026-12 改名为 about-me，仓库、目录、服务名、PWA 名均已更改）。旧名称若出现在外部文档/历史提交中即指本应用。

## 产品模块中尚无 repo 的部分
- **AI 短剧视频播放**：repo `video-player` 已建但为空，技术栈与设计待定。
- **理财知识学习**：尚无专门实现，可能复用 about-me 的学习目标能力 + ledger 的分析模块。
详见 [PRODUCT.md](PRODUCT.md)。
