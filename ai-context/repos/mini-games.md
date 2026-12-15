# mini-games

- Remote: https://github.com/HelloJocelyn/mini-games.git
- 定位：静态网页小游戏集合，目前只有一款《云隐修仙录》——在云隐洞府合成灵物、完成宗门悬赏，从炼气迈入筑基；另有"修炼地图"页（`cultivation.html`）。
- 结构：全部在 `dist/`（`index.html`、`game.js`、`rules.js` 规则、`save.js` 存档、`cultivation.js`、`style.css`、`art/` 素材、`app.webmanifest` PWA）。**没有源码构建步骤**，`dist/` 就是源码，提交信息多为 "Update Site source"。
- 托管：`.openai/hosting.json` 指向 OpenAI 托管的静态站点（`static.directory = dist`）。
- 无后端，存档在客户端。语言：简体中文。
- 对合并的意义：对应产品的**小游戏**模块，可作为独立入口，以子路径或 iframe 方式并入；若要与账号体系结合需新增存档同步。
