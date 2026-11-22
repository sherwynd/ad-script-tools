# Ad Script Tools / 广告脚本工具

Two AI agent skills for planning and writing filmable social video ads:

- **script-create**: develops an ad script with a hook, spoken lines, shots, captions, CTA and, when available, researched video references.
- **script-help**: explains the workflow and gives examples.

## Install with npx

Requires [Node.js](https://nodejs.org/) and access to this private repository. Authenticate Git for GitHub with an account that has been granted access, then run in your project:

```bash
npx skills add sherwynd/ad-script-tools
```

Choose the skills and your AI agent when prompted. To install both for Codex globally instead:

```bash
npx skills add sherwynd/ad-script-tools --skill '*' --agent codex --global
```

See the [skills CLI documentation](https://github.com/vercel-labs/skills) for other agents and installation options. Restart your agent if it does not immediately discover newly installed skills.

## Use in Codex

Type `$script-help` for a tutorial, or `$script-create` to start. For example:

> $script-create Create a 30-second video ad for a free webinar for Malaysian property agents. The goal is registration. Give me spoken lines, shots, captions and a CTA.

The creator can also suggest three angles first. Video research depends on accessible public sources and is labelled when it cannot be verified.

## SOP and package contents

The reusable workflow and available SOP summary are in `.agents/skills/script-create/SKILL.md`; usage guidance is in `.agents/skills/script-help/SKILL.md`. The original client SOP PDF is **not** included in the supplied package. Add it only if you have the source and the right to share it. No unprovided SOP details have been reconstructed.

## Original launcher

On macOS or Linux, run `bash start.command` from this folder. The launcher accepts `/script-help` and `/script-create`; creation requires an installed and authenticated Codex CLI.

## 中文简介

使用 `npx skills add sherwynd/ad-script-tools` 安装后，在 Codex 输入 `$script-help` 查看教程，或输入 `$script-create` 开始创作。原始客户 SOP PDF 不在此包内；现有流程摘要保存在技能文件中。
