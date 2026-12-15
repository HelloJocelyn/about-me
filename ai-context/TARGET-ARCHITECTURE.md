# 目标架构

> 状态：规划。完整设计见分支 `codex/personal-workstation` 的 `doc/workstation-technical-architecture.md`（含 mermaid 图、本地启动方式）。以下是摘要。

## 运行边界
| 模块 | 栈 | 边界 |
|------|----|------|
| 个人站（about-me） | Vite + Go + SQLite（计划） | 私有入口，应用与 API 同一入口保护；数据库留在服务端 |
| video-player | React + Go + SQLite；对象存储 | 独立公开站；上传/发布 API 受保护 |
| mini-games | 静态网页；以后可能 TS 共享逻辑 | 网页独立公开，小程序独立发版 |
| auth-center | Rust + Axum + Tokio，OIDC | 独立登录域名和数据库 |
| ledger | Spring Boot / Next.js / Rust | 独立模块；与个人站账本分工待定 |

```
本人 → 个人站(Vite+Go) → Notion（只读：学习大纲与笔记）
                      → SQLite（计划：学习缓存、账本）
                      → 视频站 / 小游戏（入口跳转）
个人站、视频发布后台、游戏账号 -. 后续统一登录 .-> auth-center
```

## 已定原则
- 模块独立部署，可集成；认证走 auth-center；真实私人数据只在受保护环境。
- Notion 第一阶段只读，是否写回待定。
- 账本按最小货币单位存整数、按币种统计，定期备份私有数据库。
- 当前 Go 服务无内置登录，仅供本机开发；**正式部署前必须保护页面和 API**。

## 待定
- ledger 与个人站生活账本的分工；ledger 是否继续独立演进。
- 旧版 FastAPI 自习室何时下线；其部署（`deploy.sh`、`/opt/about-me`）与个人站如何并存。
- 个人站正式名称；Notion 入口与大纲字段；视频存储供应商。
