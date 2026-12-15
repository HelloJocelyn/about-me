# auth-center

- Remote: https://github.com/HelloJocelyn/auth-center.git
- 定位：产品的统一认证中心。OIDC 授权码流程 + PKCE，各应用注册独立客户端和回调地址，应用自己管理会话和资源权限。
- 技术栈：Rust + Axum + Tokio，使用成熟的 OIDC 实现（不自己造协议）。
- 状态：**空 repo，尚无代码**（2026-12-15）。
- 计划：初期只接自己的应用；先用两个测试应用验证统一登录、退出、权限隔离，并验证账号恢复、凭证撤销、密钥轮换；之后再评估接个人站、视频发布后台、游戏账号。第三方接入单独规划。
- 注意：`ledger/auth/`（Spring Boot）是另一个实现，**不是**统一认证。
