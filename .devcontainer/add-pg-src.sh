#!/bin/sh
#
# Add the PostgreSQL source tree to the VS Code workspace.

MARKER=/home/vscode/.pg-src-added
SRC=/usr/local/src/postgresql

[ -f "$MARKER" ] && exit 0

CLI=$(ls -td "$HOME"/.vscode-server*/bin/*/bin/remote-cli/code 2>/dev/null | head -1)
if [ -z "$CLI" ]; then
    echo "VS Code remote CLI not found, skipping adding $SRC" >&2
    exit 0
fi

# Wait (up to ~30s) for the IPC socket of the attached window
for _ in $(seq 1 30); do
    SOCK=$(ls -t /tmp/vscode-ipc-*.sock 2>/dev/null | head -1)
    [ -n "$SOCK" ] && break
    sleep 1
done

if [ -z "$SOCK" ]; then
    echo "VS Code IPC socket not found, skipping adding $SRC" >&2
    exit 0
fi

VSCODE_IPC_HOOK_CLI="$SOCK" "$CLI" --add "$SRC" && touch "$MARKER"
