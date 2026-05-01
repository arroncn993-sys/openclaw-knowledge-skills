#!/bin/bash
set -eu

VAULT="${OPENCLAW_VAULT:-$(pwd)}"
RUN_ROOT="${COMPILE_TASK_RUN_ROOT:-$VAULT/Openclaw/Ops/compile/runs}"
TASK_ID=""
TARGET_DOC=""
FINAL_STATUS=""
ERRORS="[]"
QUERY_HISTORY_CALLS="[]"
STEPS="[]"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --task-id)
      TASK_ID="$2"; shift 2 ;;
    --target-doc)
      TARGET_DOC="$2"; shift 2 ;;
    --final-status)
      FINAL_STATUS="$2"; shift 2 ;;
    --errors)
      ERRORS="$2"; shift 2 ;;
    --query-history-calls)
      QUERY_HISTORY_CALLS="$2"; shift 2 ;;
    --steps)
      STEPS="$2"; shift 2 ;;
    *)
      echo "未知参数: $1"
      exit 1 ;;
  esac
done

[ -z "$TASK_ID" ] && TASK_ID="$(date +%Y%m%d-%H%M%S)-compile"
DAY_DIR="$RUN_ROOT/$(date +%Y-%m-%d)"
mkdir -p "$DAY_DIR"
OUT="$DAY_DIR/${TASK_ID}.log"

cat > "$OUT" <<EOF
{
  "task_id": "$TASK_ID",
  "time": "$(date '+%Y-%m-%d %H:%M:%S')",
  "target_doc": "$TARGET_DOC",
  "steps": $STEPS,
  "errors": $ERRORS,
  "query_history_calls": $QUERY_HISTORY_CALLS,
  "final_status": "$FINAL_STATUS"
}
EOF

echo "✅ task log written: $OUT"
exit 0
