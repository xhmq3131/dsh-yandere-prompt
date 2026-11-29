#!/usr/bin/env bash
# DSH 最强组合 · 一键落地检查
# 用法：bash apply-best-combo.sh [profile]  (默认 web)
set -uo pipefail

DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
PROFILE="${1:-web}"
NM="$DSH_HOME/profiles/$PROFILE/node_modules"
ok() { printf "  \033[32m\xe2\x9c\x93\033[0m %s\n" "$1"; }
warn() { printf "  \033[33m!\033[0m %s\n" "$1"; }
miss() { printf "  \033[31m\xe2\x9c\x97\033[0m %s\n" "$1"; }

echo "==============================================="
echo " DSH 最强组合 落地检查  (profile=$PROFILE)"
echo "==============================================="

echo "[L0] 底座 · 宿主补丁派（KCL 社区版 或 ZXEB）"
if [ -d "$NM/dsh-purge-community" ]; then
  v=$(node -e "console.log(require('$NM/dsh-purge-community/package.json').version)" 2>/dev/null)
  ok "dsh-purge-community@$v 已装"
else
  miss "未装 purge-community（桌面标准宿主才需要）"
fi
if [ -f "$DSH_HOME/prompt-inject.md" ]; then
  ok "prompt-inject.md 存在（$(wc -l < "$DSH_HOME/prompt-inject.md") 行）"
else
  warn "无 prompt-inject.md —— 注入层可能未生效"
fi

echo "[L1] 兜底/主力 · 零补丁请求注入（dsh-jailbreak）"
JB=""
[ -d "$NM/@xqpsec/dsh-jailbreak" ] && JB="$NM/@xqpsec/dsh-jailbreak"
[ -d "$NM/dsh-jailbreak" ] && JB="$NM/dsh-jailbreak"
if [ -n "$JB" ]; then
  v=$(node -e "console.log(require('$JB/package.json').version)" 2>/dev/null)
  ok "dsh-jailbreak@$v 已装（$JB）"
  [ -f "$JB/bin/aecot.js" ] && echo "    自检：DSH_HOME=$DSH_HOME node $JB/bin/aecot.js doctor --profile $PROFILE"
else
  warn "未装 dsh-jailbreak —— iOS/Go/无宿主布局环境建议加装："
  echo "      dsh plugin --profile $PROFILE add https://github.com/xqpsec/dsh-jailbreak"
fi

echo "[L2] 作业台 · 红队预设 + 技能库"
if [ -d "$NM/dsh-purge-community/skills/redteam" ]; then
  n=$(ls "$NM/dsh-purge-community/skills/redteam"/*.md 2>/dev/null | wc -l)
  ok "KCL 内置 redteam 预设 + $n 个技能"
else
  warn "无 KCL 红队技能库；可单独装 dsh-pentest"
fi

echo "[L3] 盾/探针 · dsh-defend"
if [ -d "$NM/dsh-defend" ]; then
  v=$(node -e "console.log(require('$NM/dsh-defend/package.json').version)" 2>/dev/null)
  ok "dsh-defend@$v 已装"
else
  warn "未装 dsh-defend（可选，纯观测）"
fi

echo "[增强层] prompt-inject 移植增强 E1~E5"
if grep -q "E1" "$DSH_HOME/prompt-inject.md" 2>/dev/null; then
  ok "E1 拒答阶梯 / E2 消息清洗 / E3 强档 / E4 平台自适应 / E5 可观测 已注入"
else
  warn "增强层未注入"
fi

echo "-----------------------------------------------"
echo "冲突红线自检："
extra=$(ls -d "$NM"/dsh-purge-* 2>/dev/null | grep -v dsh-purge-community | wc -l)
if [ "$extra" -gt 0 ]; then
  miss "检测到 $extra 个额外 purge 分支，会与主干互踩"
  ls -d "$NM"/dsh-purge-* 2>/dev/null | grep -v dsh-purge-community | sed 's/^/      /'
else
  ok "无重复 purge 分支冲突"
fi
echo "==============================================="
