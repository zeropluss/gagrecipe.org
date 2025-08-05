#!/bin/bash

# Claude Code 账号切换脚本
# 使用方法: ./switch-account.sh [账号名称]

CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/accounts"

# 创建账号备份目录
mkdir -p "$BACKUP_DIR"

# 如果提供了账号名称参数
if [ "$1" ]; then
    ACCOUNT_NAME="$1"
    ACCOUNT_DIR="$BACKUP_DIR/$ACCOUNT_NAME"
    
    # 保存当前账号设置
    if [ -f "$CLAUDE_DIR/settings.json" ]; then
        echo "正在保存当前账号设置..."
        mkdir -p "$ACCOUNT_DIR"
        cp "$CLAUDE_DIR/settings.json" "$ACCOUNT_DIR/"
        
        # 如果存在其他会话数据，也一并备份
        if [ -d "$CLAUDE_DIR/shell-snapshots" ]; then
            cp -r "$CLAUDE_DIR/shell-snapshots" "$ACCOUNT_DIR/" 2>/dev/null || true
        fi
        if [ -d "$CLAUDE_DIR/statsig" ]; then
            cp -r "$CLAUDE_DIR/statsig" "$ACCOUNT_DIR/" 2>/dev/null || true
        fi
    fi
    
    echo "账号设置已保存到: $ACCOUNT_DIR"
fi

# 清除当前会话数据
echo "正在清除当前会话数据..."
rm -rf "$CLAUDE_DIR/shell-snapshots"
rm -rf "$CLAUDE_DIR/statsig"
rm -rf "$CLAUDE_DIR/todos"

# 重置配置
echo "正在重置配置..."
cat > "$CLAUDE_DIR/settings.json" << EOF
{
  "\$schema": "https://json.schemastore.org/claude-code-settings.json",
  "model": "sonnet"
}
EOF

echo "✅ 账号已重置，现在可以使用新账号登录 Claude Code"
echo "💡 使用 'claude' 命令启动并登录新账号"

# 显示可用的备份账号
echo ""
echo "📁 已备份的账号:"
if [ -d "$BACKUP_DIR" ]; then
    ls -1 "$BACKUP_DIR" 2>/dev/null || echo "  (暂无备份账号)"
else
    echo "  (暂无备份账号)"
fi

echo ""
echo "🔄 恢复账号使用: ./restore-account.sh [账号名称]"