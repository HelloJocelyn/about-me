# ledger

- Remote: https://github.com/HelloJocelyn/ledger.git
- 定位：个人记账与资金分析（产品名 **LedgerX**）。用户把银行卡/PayPay/信用卡/股票账户抽象为"卡（Account）"，通过**交易截图导入**生成账本，区分消费/收入/账户间转账，再做分析。设计文档：`doc/product-design-ledgerx-v0.md`；早期构想 `Design.md`（支付 + 量化分析双层平台）。
- 子模块（状态以各目录 README 为准）：
  | 目录 | 作用 | 技术 |
  |------|------|------|
  | `backend/` | 业务后端多模块：`app`、`ledger`、`list`、`quant-engine`、`utilities` | Gradle，Spring Boot |
  | `auth/` | 独立认证服务：身份/OTP、注册、WebAuthn passkey、Bearer 会话、可选 GitHub OAuth2 | Spring Boot |
  | `analysis/` | S&P500/日经 200 财报分析、美日 IPO 跟踪、确定性评分；内置演示数据，默认 :8082 | Rust |
  | `market-insight/` | "市场洞察引擎"：结构化行情、信号计算、辅助判断（非自动交易），见 `plan.md` | Gradle |
  | `frontend/dashboard/` | 看板 | Next.js |
  | `docker-compose/`, `infra/` | MySQL/Postgres 与基础设施；`makefile` 有 `up/down/backend/frontend` | Docker |
  | `doc/` | 产品设计、AI 计划、图示 | — |
- `auth/` 是 ledger 自己的认证实现，**不是**产品统一认证（统一认证是 auth-center），可作为参考。
- 注意：根 README 几乎为空（且为 UTF-16 编码），以 `doc/` 和各子模块文档为准。
- 对合并的意义：作为独立的账单/理财分析模块；与个人站内置的轻量生活账本分工待定。
