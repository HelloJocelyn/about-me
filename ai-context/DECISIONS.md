# 决策记录

格式：日期 · 决定 · 原因。新的在最上面。

## 已定
- **2026-12-15** · AI 短剧视频播放使用独立 repo `video-player`（https://github.com/HelloJocelyn/video-player.git），目前为空。
- **2026-12-15** · 增加独立的 **auth 服务**作为统一认证：产品模块保持独立、可单独部署，同时可集成到 about-me 单一产品中。现有实现为 `ledger/auth/`。
- **2026-12-15** · 产品愿景：集学习状态与管理、小游戏、AI 短剧视频播放、个人账单管理、理财知识学习与理财状态管理于一体的个人产品（见 PRODUCT.md）。
- **2026-12-15** · 以 `about-me` 作为枢纽 repo，产品级 AI 上下文放 `ai-context/`。
  原因：几个 repo 分开管理，AI 缺乏全局上下文；换电脑后只 clone 枢纽即可了解全局。
- **2026-12-15** · 原 `LearnTogether` 改名为 `about-me`（GitHub repo、本地目录、应用名、服务名 `about-me-backend`、服务器路径 `/opt/about-me`、环境变量 `ABOUT_ME_ROOT`）。
  原因：该 repo 升级为整个产品的枢纽。
- **2026-12-15** · 根目录入口文件为 `AGENTS.md`，`CLAUDE.md` 仅 `@AGENTS.md` 引入，保证不同 AI 读同一份。

## 待定
- auth 是否迁出为独立 repo；token 校验方式；各模块的"无 auth 独立模式"如何实现
- 理财学习模块放哪个 repo / 是否新建；video-player 的技术栈、视频来源与存储
- 认证、数据库、前端壳、仓库形态（见 TARGET-ARCHITECTURE.md）
