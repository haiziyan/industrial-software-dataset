#!/bin/bash

# ==============================================================================
# 工业软件数据集 - 更新所有子模块脚本
# ==============================================================================

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}   更新所有子模块到最新版本${NC}"
echo -e "${GREEN}================================================${NC}"

echo -e "\n${YELLOW}正在更新子模块...${NC}"

# 方法1：使用 git submodule update --remote（推荐）
git submodule update --remote --merge

echo -e "\n${GREEN}✅ 所有子模块已更新！${NC}"

# 显示更新状态
echo -e "\n${YELLOW}子模块状态：${NC}"
git submodule status | head -20
echo "..."
TOTAL=$(git submodule status | wc -l)
echo -e "${GREEN}共 $TOTAL 个子模块${NC}"

echo -e "\n${YELLOW}如有变更，请提交：${NC}"
echo -e "  git add ."
echo -e "  git commit -m 'Update submodules'"
echo -e "  git push"
