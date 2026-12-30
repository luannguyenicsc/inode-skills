#!/bin/sh
# Cài skill "inode" cho agent từ GitHub (Claude Code mặc định; đặt SKILLS_DIR cho công cụ khác).
# Dùng: curl -fsSL https://raw.githubusercontent.com/luannguyenicsc/inode-skills/main/install.sh | sh
set -eu
BASE="${INODE_SKILL_BASE:-https://raw.githubusercontent.com/luannguyenicsc/inode-skills/main/skills/inode}"
DIR="${SKILLS_DIR:-$HOME/.claude/skills}/inode"
mkdir -p "$DIR/references"
for f in SKILL.md references/api.md references/servers.md references/billing.md references/tickets.md references/admin.md references/staging.md; do
  curl -fsSL "$BASE/$f" -o "$DIR/$f"
done
echo "Đã cài skill inode vào $DIR"
echo "Đặt biến cho agent: export INODE_URL=${INODE_URL:-https://my.inode.vn}; export INODE_API_KEY=ino_..."
