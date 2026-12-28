# about-me

Hub repository of the about-me product. It holds two things:

- the **personal workstation** (active work, branch `codex/personal-workstation`): a React frontend plus a small Go API;
- the **legacy study room** (tagged `v1.0.0`): a FastAPI + SQLite backend with check-ins and LiveKit meetings.

It also keeps the product-level context shared with the sibling repos `ledger`, `mini-games` and `video-player`.

## Directory structure

```
about-me/
├── ai-context/            Product-level AI context (vision, repo map, target architecture, decisions)
│   ├── README.md          Entry point and reading order
│   ├── PRODUCT.md  REPOS.md  WORKSPACE.md  TARGET-ARCHITECTURE.md  DECISIONS.md
│   ├── repos/             One summary per sibling repo
│   └── repos.txt          Repo list used by scripts/bootstrap-workspace.sh
├── frontend/              Vite + React + TypeScript app (workstation UI and study room UI)
│   ├── src/
│   │   ├── App.tsx  main.tsx  api.ts  i18n.tsx   Routes, entry, API client, EN/ZH/JA strings
│   │   ├── pages/         Route-level pages
│   │   ├── components/    Shared UI components
│   │   ├── webrtc/        LiveKit meeting client
│   │   └── utils/
│   ├── public/            Static assets and PWA icons
│   ├── .env.*             Edition and mode settings (lite / full / lan / development)
│   ├── nginx.conf  Dockerfile
│   └── vite.config.ts     Dev proxy: /api/workstation -> Go :8001, /api -> FastAPI :8000
├── workstation-backend/   Go API for the personal workstation (listens on 127.0.0.1:8001)
├── backend/               Legacy study room API: FastAPI + SQLAlchemy + SQLite
│   ├── app/               main.py, models.py, crud.py, schemas.py, meeting_live.py, ...
│   ├── config/            Check-in window JSON (local / production)
│   ├── doc/app.sql        Schema reference
│   ├── practice/          Standalone signal-processing experiments
│   ├── .env.example  requirements.txt  Dockerfile
├── intelligence/          Ontology and learning-model sketches (not wired into the app)
├── doc/                   Documentation
│   ├── workstation-product-design.md
│   ├── workstation-technical-architecture.md   Local startup for the workstation
│   ├── workstation-projects.md                 Portfolio of the four repos
│   ├── study-room-legacy.md                    Former README: study room setup, deploy, check-in rules
│   ├── product-overview.md  deploy-vultr.md  practice-photo-shortcut.md
│   ├── knowledge/         Troubleshooting and WebRTC/LiveKit notes
│   └── planning/          Feature plans
├── infra/                 Deployment: systemd unit, Nginx config, deploy-vultr.sh
├── scripts/               bootstrap-workspace.sh, db-migrate.sh
├── .github/workflows/     CI (build.yml)
├── .claude/               Claude Code commands (start, stop, deploy, push) and skills
├── docker-compose.yml  docker-compose-local.yml   Full stack / LiveKit only for local dev
├── start-local.sh  deploy.sh                      Local launcher / EC2 deploy
├── plan.md                Plan for the attendance photo import feature
└── AGENTS.md  CLAUDE.md   Agent context (CLAUDE.md points to AGENTS.md)
```

## Where to start

| Goal | Read |
|------|------|
| Product vision and the other repos | [ai-context/README.md](ai-context/README.md) |
| Run the personal workstation locally | [doc/workstation-technical-architecture.md](doc/workstation-technical-architecture.md) |
| Workstation product design | [doc/workstation-product-design.md](doc/workstation-product-design.md) |
| Study room setup, Docker, EC2 deploy, check-in rules | [doc/study-room-legacy.md](doc/study-room-legacy.md) |
| Agent-oriented summary of the study room code | [AGENTS.md](AGENTS.md) |

## Quick start (workstation)

Run in two terminals. Requires Go 1.26 and Node.js.

```bash
cd workstation-backend && go run .
```

```bash
cd frontend && npm ci && npm run dev -- --host 127.0.0.1 --port 5174
```

Open http://127.0.0.1:5174/.
