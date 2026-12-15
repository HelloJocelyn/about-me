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
- `auth/` 将作为**全产品统一认证服务**使用（见 DECISIONS.md），是否迁出为独立 repo 待定；修改它时要考虑被其他模块依赖，避免与 ledger 业务耦合。
- 注意：根 README 几乎为空（且为 UTF-16 编码），以 `doc/` 和各子模块文档为准。
- 对合并的意义：对应产品的**个人账单管理**模块，`analysis/`、`market-insight/` 支撑**理财状态管理**；自带认证服务和关系型数据库，是统一登录/数据层的候选来源。
