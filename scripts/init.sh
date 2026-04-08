#!/bin/bash

# ==============================================================================
# 工业软件数据集 - 一键初始化脚本
# ==============================================================================

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}   工业软件数据集 - 一键初始化${NC}"
echo -e "${GREEN}================================================${NC}"

# 检查是否在 git 仓库中
if [ ! -d ".git" ]; then
    echo -e "\n${YELLOW}初始化 Git 仓库...${NC}"
    git init
    git branch -M main
fi

# 添加脚本执行权限
echo -e "\n${YELLOW}设置脚本权限...${NC}"
chmod +x scripts/*.sh

# 添加初始文件
echo -e "\n${YELLOW}添加初始文件...${NC}"
git add README.md scripts/ data/ docs/
git commit -m "Initial commit: Industrial Software Dataset" 2>/dev/null || echo "  已有提交，跳过"

# 添加子模块
echo -e "\n${BLUE}是否添加所有子模块？(y/n)${NC}"
read -r answer
if [ "$answer" = "y" ] || [ "$answer" = "Y" ]; then
    ./scripts/add_submodules.sh
    git add .
    git commit -m "Add all industrial software submodules"
fi

echo -e "\n${GREEN}================================================${NC}"
echo -e "${GREEN}   ✅ 初始化完成！${NC}"
echo -e "${GREEN}================================================${NC}"
echo -e "\n下一步："
echo -e "  1. 在 GitHub 创建仓库: industrial-software-dataset"
echo -e "  2. 添加远程仓库: git remote add origin https://github.com/YOUR_USERNAME/industrial-software-dataset.git"
echo -e "  3. 推送代码: git push -u origin main"
