# about-me（枢纽 repo，原 LearnTogether）

- Remote: https://github.com/HelloJocelyn/about-me.git ；核心分支 `codex/personal-workstation`。
- 三重身份：① **个人工作站**（新，产品主体）；② **旧版自习室**（学习小组打卡/LiveKit 会议，tag `v1.0.0`，FastAPI，保留）；③ 产品级 AI 上下文枢纽（`ai-context/`）。
- 个人站：`frontend/index.html`（首页原型）、`workstation-backend/`（Go，`GET /api/workstation/health`，:8001）。设计见 `doc/workstation-*.md`。
- 旧版细节（架构、API、数据模型）见根目录 [AGENTS.md](../../AGENTS.md)，它描述的是旧版自习室（FastAPI :8000）。
- 本地：Vite 将 `/api/workstation` 转给 Go :8001，其余 `/api` 转 FastAPI :8000。
- 其他：`intelligence/ontology/` 为未接入的学习本体草稿。
