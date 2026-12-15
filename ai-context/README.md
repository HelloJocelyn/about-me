# ai-context — 产品级 AI 上下文

`about-me` 是整个产品的**枢纽 repo**。几个独立 repo 将来会合成一个产品，
但目前分开管理，所以产品级的信息（愿景、repo 地图、目标架构、决策）统一放在这里。
各 repo 自己的实现细节留在各自 repo，不要在这里重复。

## 阅读顺序
1. [PRODUCT.md](PRODUCT.md) — 最终要做成什么
2. [REPOS.md](REPOS.md) — 有哪些 repo、remote 地址、职责、状态
3. [WORKSPACE.md](WORKSPACE.md) — 本地目录约定，新电脑怎么 clone 齐
4. [TARGET-ARCHITECTURE.md](TARGET-ARCHITECTURE.md) — 合并后的目标架构（规划，非现状）
5. [DECISIONS.md](DECISIONS.md) — 已做的决定和待定问题
6. `repos/<name>.md` — 各 repo 的摘要

## 约定
- 每个文档里的内容要标注状态：**已实现 / 计划中 / 待定**。AI 不要把"计划中"当成已存在。
- 产品级信息只在这里写一份；其他 repo 的 AGENTS.md/CLAUDE.md 只放指针。
- 本目录的内容有变化（新增 repo、改名、做了架构决定）时，同步更新 REPOS.md 与 DECISIONS.md。
