# 本地工作区约定

三个 repo 并排 clone 到同一父目录（父目录本身**不是** git repo）：

```
<workspace>/
├── about-me/      # 枢纽 repo（本 repo）
├── ledger/
└── mini-games/
```

> 作者当前机器上是 `~/Documents/self/workspace/about-me/{about-me,ledger,mini-games}`，
> 即父目录也叫 about-me；这只是个人路径，不是约定。

## 新电脑初始化
```bash
git clone https://github.com/HelloJocelyn/about-me.git
cd about-me
./scripts/bootstrap-workspace.sh   # clone 缺失的兄弟 repo，并在父目录生成 CLAUDE.md
```
脚本的 repo 清单在 `ai-context/repos.txt`，新增 repo 时同时更新它和 [REPOS.md](REPOS.md)。

## 让 AI 同时看到三个 repo
- 在**父目录**启动 Claude Code：父目录的 `CLAUDE.md`（由脚本生成）会引入 `about-me/AGENTS.md`，从而能读到 `ai-context/`。
- 或在某个 repo 里启动，并加 `--add-dir ../about-me`。
- 如果只打开了某个 repo 而兄弟 repo 不在本地，请先读 [REPOS.md](REPOS.md) 了解全貌，需要时让用户 clone。
