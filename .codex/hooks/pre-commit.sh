#!/bin/bash
# git pre-commit 훅으로 연결해 사용한다
# 설정: ln -sf ../../.codex/hooks/pre-commit.sh .git/hooks/pre-commit

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
python "$ROOT/.codex/scripts/validate.py" 2>&1 | tail -6

if [ $? -ne 0 ]; then
  echo "[harness] 동기화 갭 발견 — 위 항목을 수정한 후 다시 커밋하세요"
  exit 1
fi
