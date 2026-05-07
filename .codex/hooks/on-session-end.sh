#!/bin/bash
# 세션 종료 전 수동으로 실행한다
# bash .codex/hooks/on-session-end.sh

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
MEMORY="$ROOT/.codex/memory/MEMORY.md"

TODAY=$(date +%Y-%m-%d)
if ! grep -q "$TODAY" "$MEMORY" 2>/dev/null; then
  echo "[memory] 오늘($TODAY) 갱신 기록 없음 — 중요한 결정이나 오류가 있었다면 memory를 갱신하세요"
fi
