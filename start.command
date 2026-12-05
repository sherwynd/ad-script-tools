#!/bin/bash
set -eu
cd "$(dirname "$0")"
while true; do
  printf '\n输入 /market-scout、/script-create 或 /script-help，退出请输入 /quit\n> '
  IFS= read -r line || break
  case "$line" in
    /script-help)
      cat <<'GUIDE'
/market-scout  找近期同行及跨行业广告，推荐一个适合老师的方向，附原帖。
/script-create  开始写广告。用一句话告诉它：推广什么、给谁看、想让对方做什么。
例子：马来西亚房产经纪，免费中文客户跟进讲座，希望观众点链接报名。
想先选创意？加一句「先给我三个角度，附这星期的社媒原帖视频」。
想直接开拍？加一句「直接写完整口播、分镜、字幕和报名 CTA」。
也可以把 brief 直接写在 /script-create 后面。进入 Codex 后继续在同一个对话修改。
GUIDE
      ;;
    /market-scout|"/market-scout "*|/script-create|"/script-create "*)
      if ! command -v codex >/dev/null; then
        echo '需要已登录的 Codex CLI。安装并登录后，再打开这个启动器。'
        continue
      fi
      command_name=${line%% *}
      skill=${command_name#/}
      brief=${line#"$command_name"}
      codex --search "Read .agents/skills/$skill/SKILL.md and apply it. Respond in Chinese by default unless the brief requests another language. Client brief:""$brief" || echo 'Codex 已退出。可以再输入命令。'
      ;;
    /quit|exit) break ;;
    *) echo '输入 /script-help 查看用法。' ;;
  esac
done
