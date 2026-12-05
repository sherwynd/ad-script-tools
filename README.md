# Ad Script Tools / 广告脚本工具

Three AI agent skills for planning and writing filmable social video ads:

- **market-scout**: finds current examples from competitors and other industries, then recommends one direction to test for the teacher.
- **script-create**: develops an ad script with a hook, spoken lines, shots, captions, CTA and, when available, researched video references.
- **script-help**: explains the workflow and gives examples.

## Install with npx

Requires [Node.js](https://nodejs.org/) and access to this private repository. Authenticate Git for GitHub with an account that has been granted access, then run in your project:

```bash
npx skills add sherwynd/ad-script-tools
```

Choose the skills and your AI agent when prompted. To install all three for Codex globally instead:

```bash
npx skills add sherwynd/ad-script-tools --skill '*' --agent codex --global
```

See the [skills CLI documentation](https://github.com/vercel-labs/skills) for other agents and installation options. Restart your agent if it does not immediately discover newly installed skills.

## Use in Codex

Try `$market-scout` with the teacher, audience and offer. Ask for a recommendation alone or add “write the script too.” In the same chat, “use that angle” carries the brief forward.

Type `$script-help` for a tutorial, or `$script-create` to start. For example:

> $script-create Create a 30-second video ad for a free webinar for Malaysian property agents. The goal is registration. Give me spoken lines, shots, captions and a CTA.

The creator can also suggest three angles first. Video research depends on accessible public sources and is labelled when it cannot be verified.

## SOP and package contents

The `script-create` skill bundles Markdown guidance derived from the complete 148-page TTS 广告创意 SOP. The rules and references install together:

- [Core rules and required deliverables](.agents/skills/script-create/SKILL.md) cover the workflow, current trend reporting, and PDF delivery.
- [Brief, research and ad teardown](.agents/skills/script-create/references/01-brief-research.md) covers audience language, active ads, current social trends and the Swipe library.
- [Angle, hook, format and script](.agents/skills/script-create/references/02-video-script.md) covers creative selection, writing and batch diversity.
- [Review, production and learning](.agents/skills/script-create/references/03-production-and-learning.md) covers shoot handoff, supporting assets, performance and project memory.

The source PDF stays local. Each reference lists source pages so the guidance can be checked against the original.

## Original launcher

On macOS or Linux, run `bash start.command` from this folder. The launcher accepts `/market-scout`, `/script-help` and `/script-create`; creation requires an installed and authenticated Codex CLI.

## 中文简介

使用 `npx skills add sherwynd/ad-script-tools` 安装后，在 Codex 输入 `$script-help` 查看教程，或输入 `$script-create` 开始创作。安装时会一并带上根据完整版 SOP 整理的规则及参考文件。用 `$market-scout` 找市场素材并取得一个推荐方向。默认交付精简口播，需要完整研究与拍摄 PDF 时请注明。
