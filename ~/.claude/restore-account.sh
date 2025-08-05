#!/bin/bash

# Claude Code 账号恢复脚本
# 使用方法: ./restore-account.sh [账号名称]

CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/accounts"

if [ -z "$1" ]; then
    echo "❌ 请提供要恢复的账号名称"
    echo "使用方法: ./restore-account.sh [账号名称]"
    echo ""
    echo "📁 可用的备份账号:"
    if [ -d "$BACKUP_DIR" ]; then
        ls -1 "$BACKUP_DIR" 2>/dev/null || echo "  (暂无备份账号)"
    else
        echo "  (暂无备份账号)"
    fi
    exit 1
fi

ACCOUNT_NAME="$1"
ACCOUNT_DIR="$BACKUP_DIR/$ACCOUNT_NAME"

if [ ! -d "$ACCOUNT_DIR" ]; then
    echo "❌ 找不到账号备份: $ACCOUNT_NAME"
    echo ""
    echo "📁 可用的备份账号:"
    if [ -d "$BACKUP_DIR" ]; then
        ls -1 "$BACKUP_DIR" 2>/dev/null || echo "  (暂无备份账号)"
    else
        echo "  (暂无备份账号)"
    fi
    exit 1
fi

echo "正在恢复账号: $ACCOUNT_NAME"

# 清除当前数据
rm -rf "$CLAUDE_DIR/shell-snapshots"
rm -rf "$CLAUDE_DIR/statsig"
rm -rf "$CLAUDE_DIR/todos"

# 恢复账号设置
if [ -f "$ACCOUNT_DIR/settings.json" ]; then
    cp "$ACCOUNT_DIR/settings.json" "$CLAUDE_DIR/"
    echo "✅ 设置文件已恢复"
fi

# 恢复会话数据
if [ -d "$ACCOUNT_DIR/shell-snapshots" ]; then
    cp -r "$ACCOUNT_DIR/shell-snapshots" "$CLAUDE_DIR/"
    echo "✅ 会话数据已恢复"
fi

if [ -d "$ACCOUNT_DIR/statsig" ]; then
    cp -r "$ACCOUNT_DIR/statsig" "$CLAUDE_DIR/"
    echo "✅ 统计数据已恢复"
fi

echo ""
echo "🎉 账号 '$ACCOUNT_NAME' 已成功恢复！"
echo "💡 现在可以使用 'claude' 命令继续使用此账号"