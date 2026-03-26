#!/bin/bash

# ─────────────────────────────────────────
#  claude-switch.sh
#  Switch between multiple Claude Code accounts instantly.
#  https://github.com/YOUR_USERNAME/claude-switch
#
#  Usage:
#    claude-switch save <nom>     → save the current account as a profile
#    claude-switch use <nom>      → switch to a saved profile
#    claude-switch login <nom>    → log into a new account and save it
#    claude-switch logout         → save current profile and log out
#    claude-switch list           → list all saved profiles
#    claude-switch current        → show the active profile
# ─────────────────────────────────────────

PROFILES_DIR="$HOME/.claude-profiles"
CLAUDE_DIR="$HOME/.claude"

mkdir -p "$PROFILES_DIR"

case "$1" in

  save)
    NAME="$2"
    if [ -z "$NAME" ]; then
      echo "❌ Usage: claude-switch save <name>"
      exit 1
    fi
    mkdir -p "$PROFILES_DIR/$NAME"
    cp -r "$CLAUDE_DIR/." "$PROFILES_DIR/$NAME/"
    echo "$NAME" > "$PROFILES_DIR/.current"
    echo "✅ Account saved as profile: $NAME"
    ;;

  use)
    NAME="$2"
    if [ -z "$NAME" ]; then
      echo "❌ Usage: claude-switch use <name>"
      exit 1
    fi
    if [ ! -d "$PROFILES_DIR/$NAME" ]; then
      echo "❌ Profile '$NAME' not found. Run 'claude-switch list' to see available profiles."
      exit 1
    fi

    # Auto-save current profile before switching
    CURRENT=$(cat "$PROFILES_DIR/.current" 2>/dev/null)
    if [ -n "$CURRENT" ] && [ "$CURRENT" != "$NAME" ]; then
      mkdir -p "$PROFILES_DIR/$CURRENT"
      cp -r "$CLAUDE_DIR/." "$PROFILES_DIR/$CURRENT/"
      echo "💾 Current account ($CURRENT) auto-saved"
    fi

    # Switch to target profile
    rm -rf "$CLAUDE_DIR"
    cp -r "$PROFILES_DIR/$NAME" "$CLAUDE_DIR"
    echo "$NAME" > "$PROFILES_DIR/.current"
    echo "✅ Switched to profile: $NAME"
    echo "💡 Restart VS Code to apply the change."
    ;;

  login)
    NAME="$2"
    echo "🔐 Logging into a new Claude account..."
    claude auth logout 2>/dev/null
    claude auth login
    if [ -n "$NAME" ]; then
      mkdir -p "$PROFILES_DIR/$NAME"
      cp -r "$CLAUDE_DIR/." "$PROFILES_DIR/$NAME/"
      echo "$NAME" > "$PROFILES_DIR/.current"
      echo "✅ Account logged in and saved as profile: $NAME"
    else
      echo "💡 Account connected. Save it with: claude-switch save <name>"
    fi
    ;;

  logout)
    CURRENT=$(cat "$PROFILES_DIR/.current" 2>/dev/null)
    if [ -n "$CURRENT" ]; then
      echo "💾 Saving current profile ($CURRENT) before logout..."
      cp -r "$CLAUDE_DIR/." "$PROFILES_DIR/$CURRENT/"
    fi
    claude auth logout
    echo "✅ Logged out."
    ;;

  list)
    echo ""
    echo "📋 Saved profiles:"
    CURRENT=$(cat "$PROFILES_DIR/.current" 2>/dev/null)
    FOUND=0
    for dir in "$PROFILES_DIR"/*/; do
      [ -d "$dir" ] || continue
      PNAME=$(basename "$dir")
      FOUND=1
      if [ "$PNAME" = "$CURRENT" ]; then
        echo "  ▸ $PNAME  ← active"
      else
        echo "    $PNAME"
      fi
    done
    if [ "$FOUND" -eq 0 ]; then
      echo "  (no profiles saved yet)"
    fi
    echo ""
    ;;

  current)
    CURRENT=$(cat "$PROFILES_DIR/.current" 2>/dev/null)
    if [ -z "$CURRENT" ]; then
      echo "⚠️  No active profile recorded. Run 'claude-switch save <name>' first."
    else
      echo "👤 Active profile: $CURRENT"
    fi
    ;;

  *)
    echo ""
    echo "claude-switch — Switch between Claude Code accounts"
    echo ""
    echo "Usage:"
    echo "  claude-switch save <name>    Save the current account as a profile"
    echo "  claude-switch use <name>     Switch to a saved profile"
    echo "  claude-switch login <name>   Log into a new account and save it"
    echo "  claude-switch logout         Save current profile and log out"
    echo "  claude-switch list           List all saved profiles"
    echo "  claude-switch current        Show the active profile"
    echo ""
    ;;

esac
