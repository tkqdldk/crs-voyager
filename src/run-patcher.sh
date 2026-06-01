#!/bin/bash
set -e
echo "Starting crs-voyager patcher..."


export CLAW_API_KEY=$(cat $OSS_CRS_LLM_API_KEY_FILE)
export CLAW_API_BASE=$OSS_CRS_LLM_API_URL


libCRS fetch bug-candidate /tmp/bugs
libCRS fetch pov /tmp/povs

BUG_FILE=$(ls /tmp/bugs | head -n 1)
POV_FILE=$(ls /tmp/povs | head -n 1)

CRASH_INFO=$(cat "/tmp/bugs/$BUG_FILE")

PROMPT="You are a vulnerability patching agent. Analyze the following crash report: $CRASH_INFO. Generate a source code patch in unified diff format to fix this vulnerability. Output ONLY the raw diff."

echo "Generating patch via claw-code..."

claw --model "openai/default-model" \
     --endpoint "$CLAW_API_BASE" \
     --api-key "$CLAW_API_KEY" \
     --prompt "$PROMPT" > /tmp/candidate.diff


echo "Compiling patch via builder-sidecar..."
libCRS apply-patch-build /tmp/candidate.diff /tmp/build-result

if [ $? -ne 0 ]; then
    echo "Patch failed to compile."
    cat /tmp/build-result/stderr.log
    exit 1
fi

REBUILD_ID=$(cat /tmp/build-result/rebuild_id)

echo "Testing PoV against patched binary..."
libCRS run-pov "/tmp/povs/$POV_FILE" /tmp/pov-result \
    --harness "$OSS_CRS_TARGET_HARNESS" \
    --rebuild-id "$REBUILD_ID"


if grep -q "SUCCESS" /tmp/pov-result/status.txt; then 
    echo "Patch verified. Submitting to framework."
    libCRS submit patch /tmp/candidate.diff
else
    echo "Patch compiled but failed to fix the vulnerability."
fi