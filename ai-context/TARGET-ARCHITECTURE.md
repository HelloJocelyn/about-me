# 目标架构

> 状态：**待定 / 规划中**。本文件描述合并后的方向，**不是现状**。现状见各 repo 的 AGENTS.md。

## 现状差异（合并要面对的）
| 维度 | about-me | ledger | mini-games |
|------|----------|--------|-----------|
| 后端 | FastAPI (Python) | Spring Boot (Java/Kotlin) + Rust 分析服务 | 无后端 |
| 前端 | Vite + React | Next.js | 原生 HTML/JS |
| 存储 | SQLite | MySQL/Postgres（docker-compose） | localStorage（`save.js`） |
| 认证 | 无（昵称） | 独立 auth 服务（OTP、passkey、OAuth） | 无 |
| 部署 | Docker / Vultr / EC2 | docker-compose | 静态托管 |

## 已定原则
- 每个模块**独立部署**，也能**集成**进 about-me 单一产品（门户/导航层把模块串起来）。
- **auth 是独立服务**，模块通过它做登录与鉴权，不各自实现。模块应保持"可无 auth 独立运行"的能力（如配置开关）。
- 现有 auth 实现：`ledger/auth/`（OTP、passkey、Bearer 会话、GitHub OAuth2）。

```
            about-me（门户 / 导航壳，待定）
   ┌──────────┬──────────┬──────────┬──────────┐
   学习       账单/理财     小游戏      视频(video-player)
   └──────────┴────┬─────┴──────────┴──────────┘
                 auth 服务（统一登录，可独立部署）
```

## 待决的合并问题（见 DECISIONS.md）
- 统一前端壳（路由/导航/i18n）还是保持多个独立前端 + 门户页？
- auth 是否从 ledger 迁出成独立 repo？各模块如何校验 token（网关 / 共享 JWT 公钥 / 调用 auth 内省）？about-me 的 FastAPI 与 mini-games 的静态站如何接入？
- 后端是否统一语言，还是按服务拆分（微服务/网关）？
- 数据库：是否统一到 Postgres？
- 仓库形态：monorepo（可用 `git subtree` 保留历史）还是继续多 repo + 枢纽？

## 原则（暂定）
- 合并前不做破坏性重构；先让各 repo 的边界清晰、接口可描述。
- 新增跨 repo 的约定先写进 DECISIONS.md。
