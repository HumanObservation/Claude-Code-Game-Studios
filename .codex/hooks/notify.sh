#!/usr/bin/env bash
# Codex Notification hook: show a desktop notification when attention is needed.

set +e

INPUT=$(cat)

# Extract message -- try jq first, fall back to grep for minimal environments.
MESSAGE=""
if command -v jq >/dev/null 2>&1; then
  MESSAGE=$(echo "$INPUT" | jq -r '.message // .body // .text // empty' 2>/dev/null)
fi
if [ -z "$MESSAGE" ]; then
  MESSAGE=$(echo "$INPUT" | grep -oE '"(message|body|text)"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n 1 | sed 's/"[^"]*"[[:space:]]*:[[:space:]]*"//;s/"$//')
fi
if [ -z "$MESSAGE" ]; then
  MESSAGE="Codex needs your attention"
fi

MESSAGE_SAFE=$(echo "$MESSAGE" | sed "s/'/''/g" | head -c 200)

if command -v powershell.exe >/dev/null 2>&1; then
  powershell.exe -NonInteractive -WindowStyle Hidden -Command "
    Add-Type -AssemblyName System.Windows.Forms
    \$notify = New-Object System.Windows.Forms.NotifyIcon
    \$notify.Icon = [System.Drawing.SystemIcons]::Information
    \$notify.BalloonTipTitle = 'Codex'
    \$notify.BalloonTipText = '$MESSAGE_SAFE'
    \$notify.Visible = \$true
    \$notify.ShowBalloonTip(5000)
    Start-Sleep -Seconds 6
    \$notify.Dispose()
  " 2>/dev/null &
fi

echo "Notification: $MESSAGE_SAFE"
exit 0
