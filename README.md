# 每日互访

静态页 + 当日 JSON。源文件就在本目录：

- `index.html` 页面（读同目录 `YYYY-MM-DD.json`）
- `2026-11-30.json` 起，由爆贴 12:00 / 20:00 例程覆写当日文件

发布：写好当日 JSON 后运行 `./publish.sh`。脚本把本目录推到 GitHub Pages，公开地址保持不变。
