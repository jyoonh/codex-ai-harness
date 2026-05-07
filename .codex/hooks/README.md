# Hooks 설정 가이드

Codex CLI는 Claude Code와 달리 PostToolUse/Stop 이벤트 훅을 지원하지 않는다.
대신 아래 스크립트를 git hooks로 연결해 유사한 효과를 얻는다.

## pre-commit 훅 (권장)

파일 수정 후 커밋 시 동기화 갭을 자동 검사한다.

```bash
# 프로젝트 루트에서 실행
ln -sf ../../.codex/hooks/pre-commit.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

## on-session-end 훅 (수동)

세션 종료 전 메모리 갱신 여부를 확인한다. 자동화가 불가하므로 직접 실행한다.

```bash
bash .codex/hooks/on-session-end.sh
```
